class ThemeParser
  class << self
    def parse(toml_content)
      colors = {}

      # Extract background color
      if match = toml_content.match(/\[colors\.primary\].*?background\s*=\s*["']([#\w]+)["']/m)
        colors[:background] = normalize_hex_color(match[1])
      end

      # Extract foreground/text color
      if match = toml_content.match(/\[colors\.primary\].*?foreground\s*=\s*["']([#\w]+)["']/m)
        colors[:text] = normalize_hex_color(match[1])
      end

      # Extract cursor color (optional, can be used for accents)
      if match = toml_content.match(/\[colors\.cursor\].*?cursor\s*=\s*["']([#\w]+)["']/m)
        colors[:cursor] = normalize_hex_color(match[1])
      end

      # Extract normal colors for syntax highlighting
      normal_colors = extract_color_palette(toml_content, "colors.normal")
      colors.merge!(normal_colors)

      # If we didn't get text color, use white as fallback
      colors[:text] ||= "#ffffff"
      colors[:background] ||= "#000000"

      colors
    end

    private

    def extract_color_palette(toml_content, section)
      colors = {}

      # Find the section
      if match = toml_content.match(/\[#{Regexp.escape(section)}\](.*?)(?=\[|\z)/m)
        section_content = match[1]

        # Extract individual colors
        colors[:black] = extract_color(section_content, "black")
        colors[:red] = extract_color(section_content, "red")
        colors[:green] = extract_color(section_content, "green")
        colors[:yellow] = extract_color(section_content, "yellow")
        colors[:blue] = extract_color(section_content, "blue")
        colors[:magenta] = extract_color(section_content, "magenta")
        colors[:cyan] = extract_color(section_content, "cyan")
        colors[:white] = extract_color(section_content, "white")
      end

      colors.compact
    end

    def extract_color(content, color_name)
      if match = content.match(/#{color_name}\s*=\s*["']([#\w]+)["']/)
        normalize_hex_color(match[1])
      end
    end

    def normalize_hex_color(color)
      return nil if color.nil?
      # Convert 0x prefix to # prefix
      color = color.sub(/^0x/i, "#")
      # Ensure it starts with #
      color = "##{color}" unless color.start_with?("#")
      # Ensure it's 6 digits (expand 3-digit hex to 6-digit)
      if color =~ /^#([0-9a-fA-F]{3})$/
        color = "##{$1[0]}#{$1[0]}#{$1[1]}#{$1[1]}#{$1[2]}#{$1[2]}"
      end
      # Ensure uppercase for consistency
      color.upcase
    end
  end
end
