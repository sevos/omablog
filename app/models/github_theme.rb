class GithubTheme
  include HTTParty
  base_uri "https://api.github.com"

  REPO_OWNER = "basecamp"
  REPO_NAME = "omarchy"
  THEMES_PATH = "themes"
  CACHE_EXPIRY = 24.hours

  class << self
    def available_themes
      Rails.cache.fetch("github_themes_list", expires_in: CACHE_EXPIRY) do
        fetch_themes_from_github
      end
    end

    def theme_colors(theme_name)
      cache_key = "github_theme_colors_#{theme_name}"
      Rails.cache.fetch(cache_key, expires_in: CACHE_EXPIRY) do
        fetch_theme_colors_from_github(theme_name)
      end
    end

    def clear_cache
      Rails.cache.delete("github_themes_list")
    end

    private

    def fetch_themes_from_github
      response = get("/repos/#{REPO_OWNER}/#{REPO_NAME}/contents/#{THEMES_PATH}")

      if response.success?
        themes = response.parsed_response
          .select { |item| item["type"] == "dir" }
          .map { |item| { name: item["name"], display_name: humanize_theme_name(item["name"]) } }
        themes
      else
        Rails.logger.error("Failed to fetch themes from GitHub: #{response.code} #{response.message}")
        []
      end
    rescue StandardError => e
      Rails.logger.error("Error fetching themes from GitHub: #{e.message}")
      []
    end

    def fetch_theme_colors_from_github(theme_name)
      url = "https://raw.githubusercontent.com/#{REPO_OWNER}/#{REPO_NAME}/master/#{THEMES_PATH}/#{theme_name}/alacritty.toml"
      response = HTTParty.get(url)

      if response.success?
        ThemeParser.parse(response.body)
      else
        Rails.logger.error("Failed to fetch theme colors for #{theme_name}: #{response.code}")
        nil
      end
    rescue StandardError => e
      Rails.logger.error("Error fetching theme colors for #{theme_name}: #{e.message}")
      nil
    end

    def humanize_theme_name(name)
      name.split("-").map(&:capitalize).join(" ")
    end
  end
end
