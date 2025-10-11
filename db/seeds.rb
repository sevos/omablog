# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Skip seeding in production to allow onboarding flow
if Rails.env.production?
  puts "Skipping seeds in production environment"
  return
end

# Create or update blog
if Blog.exists?
  blog = Blog.first
  blog.update!(
    title: "My Omablog",
    subtitle: "Thoughts, ideas, and stories",
    author_name: "John Doe",
    author_bio: "A passionate developer sharing thoughts on web development, Ruby on Rails, and modern software engineering practices."
  )
  puts "Updated blog settings"
else
  Blog.create!(
    title: "My Omablog",
    subtitle: "Thoughts, ideas, and stories",
    author_name: "John Doe",
    author_bio: "A passionate developer sharing thoughts on web development, Ruby on Rails, and modern software engineering practices.",
    password: "qwerty",
    password_confirmation: "qwerty"
  )
  puts "Created blog with password: qwerty"
end

# Clear existing posts
Post.destroy_all

# Create sample blog posts
posts_data = [
  {
    title: "Getting Started with Ruby on Rails 8",
    content: <<~HTML
      <h2>Introduction to Rails 8</h2>
      <p>Rails 8 brings exciting new features and improvements to the Ruby on Rails framework. In this post, we'll explore some of the most significant changes and how they can benefit your development workflow.</p>
      <p>The latest version focuses on simplifying the developer experience while maintaining the power and flexibility that Rails is known for. From improved asset handling to better performance, there's a lot to love about Rails 8.</p>
      <h3>Key Features</h3>
      <p>One of the standout features is the new asset pipeline implementation. It's faster, more intuitive, and works seamlessly with modern JavaScript tooling. Additionally, the framework now includes better support for modern deployment strategies.</p>
    HTML
  },
  {
    title: "The Art of Clean Code",
    content: <<~HTML
      <p>Writing clean code is an essential skill for any developer. It's not just about making your code work; it's about making it readable, maintainable, and elegant.</p>
      <p>Clean code is code that is easy to understand and easy to change. It follows consistent conventions, has meaningful names, and is well-organized. When you write clean code, you're not just writing for the computer—you're writing for other developers, including your future self.</p>
      <h3>Principles of Clean Code</h3>
      <p>Start with meaningful variable names. Instead of using abbreviations or single letters, use names that clearly express what the variable represents. Your code should read like a well-written story, where each variable and function name contributes to the narrative.</p>
    HTML
  },
  {
    title: "Modern CSS Techniques for 2025",
    content: <<~HTML
      <h2>The Evolution of CSS</h2>
      <p>CSS has come a long way from its humble beginnings. Today's CSS is powerful, flexible, and capable of creating stunning user interfaces without relying heavily on JavaScript.</p>
      <p>In 2025, we're seeing widespread adoption of features like container queries, cascade layers, and advanced color functions. These tools allow developers to create more responsive and maintainable stylesheets than ever before.</p>
      <p>Grid and Flexbox have become the standard for layout, replacing older float-based techniques. The combination of these technologies gives developers unprecedented control over page layout and component design.</p>
    HTML
  },
  {
    title: "Understanding Database Indexing",
    content: <<~HTML
      <p>Database indexing is one of the most important concepts for optimizing query performance. Yet, many developers don't fully understand how indexes work or when to use them.</p>
      <p>An index is like a book's table of contents—it helps the database find data quickly without scanning every row. When used correctly, indexes can dramatically improve query performance. However, they come with trade-offs that every developer should understand.</p>
      <h3>When to Use Indexes</h3>
      <p>You should consider adding an index when you frequently query a column in WHERE clauses, join conditions, or ORDER BY statements. Foreign keys are often good candidates for indexing, as are columns used in search functionality.</p>
    HTML
  },
  {
    title: "The Power of Test-Driven Development",
    content: <<~HTML
      <h2>Why TDD Matters</h2>
      <p>Test-Driven Development (TDD) is more than just a testing strategy—it's a design methodology that leads to better, more maintainable code.</p>
      <p>The TDD cycle is simple: write a failing test, write the minimum code to make it pass, then refactor. This red-green-refactor cycle encourages you to think about your API design before implementing it, leading to cleaner interfaces and better separation of concerns.</p>
      <p>While TDD requires discipline and practice, the benefits are substantial. Your code becomes more modular, easier to refactor, and you gain confidence that changes won't break existing functionality. The test suite becomes living documentation of how your code should behave.</p>
    HTML
  },
  {
    title: "Building Scalable Web Applications",
    content: <<~HTML
      <p>Scalability is a critical consideration for any web application that expects to grow. But what does it really mean to build a scalable application?</p>
      <p>Scalability isn't just about handling more users—it's about maintaining performance and reliability as your application grows. This includes horizontal scaling (adding more servers), vertical scaling (upgrading server resources), and architectural decisions that support growth.</p>
      <h3>Key Strategies</h3>
      <p>Start with a solid foundation. Use caching effectively, optimize database queries, and implement proper indexing. Design your application to be stateless where possible, making it easier to distribute load across multiple servers. Consider using message queues for background processing and implement proper monitoring from day one.</p>
    HTML
  },
  {
    title: "The Future of JavaScript Frameworks",
    content: <<~HTML
      <h2>Where Are We Heading?</h2>
      <p>The JavaScript ecosystem is constantly evolving, with new frameworks and tools emerging regularly. Looking ahead, we can see clear trends shaping the future of frontend development.</p>
      <p>Server-side rendering is making a strong comeback, but with a modern twist. Frameworks are now offering hybrid approaches that combine the best of server-side and client-side rendering, giving developers flexibility and users fast, interactive experiences.</p>
      <p>We're also seeing a focus on bundle size and performance. The next generation of frameworks prioritizes shipping less JavaScript to the browser, using techniques like partial hydration and island architecture to deliver faster, more efficient applications.</p>
    HTML
  },
  {
    title: "API Design Best Practices",
    content: <<~HTML
      <p>Designing a good API is an art form. A well-designed API is intuitive, consistent, and a joy to work with. A poorly designed API leads to confusion, bugs, and frustrated developers.</p>
      <h3>RESTful Principles</h3>
      <p>While REST isn't the only approach to API design, it provides a solid foundation. Use HTTP methods appropriately: GET for retrieving data, POST for creating resources, PUT for updates, and DELETE for removal. Make your endpoints predictable and hierarchical.</p>
      <p>Versioning is crucial for maintaining backward compatibility. Include version information in your API URLs or headers, and commit to supporting older versions for a reasonable period. Your API consumers need stability and predictability.</p>
    HTML
  }
]

posts_data.each_with_index do |post_data, index|
  Post.create!(
    title: post_data[:title],
    content: post_data[:content],
    published_at: (8 - index).days.ago,
    created_at: (8 - index).days.ago,
    updated_at: (8 - index).days.ago
  )
end

# Create additional posts to test pagination
topics = [
  "Web Performance", "Security", "DevOps", "Microservices", "GraphQL",
  "TypeScript", "Docker", "Kubernetes", "Redis", "PostgreSQL",
  "MongoDB", "React", "Vue.js", "Angular", "Svelte",
  "Next.js", "Remix", "Astro", "Tailwind CSS", "Design Systems",
  "Accessibility", "SEO", "Mobile Development", "Progressive Web Apps", "WebAssembly",
  "Machine Learning", "AI Integration", "Serverless", "Edge Computing", "Web3"
]

30.times do |i|
  Post.create!(
    title: "Understanding #{topics[i % topics.length]} in Modern Development",
    content: <<~HTML,
      <h2>Introduction to #{topics[i % topics.length]}</h2>
      <p>This is an automatically generated post about #{topics[i % topics.length]}. In the modern web development landscape, understanding #{topics[i % topics.length]} has become increasingly important.</p>
      <p>Developers today need to stay current with emerging technologies and best practices. #{topics[i % topics.length]} represents an important piece of the puzzle in building robust, scalable applications.</p>
      <h3>Key Concepts</h3>
      <p>There are several important aspects to consider when working with #{topics[i % topics.length]}. Each brings its own challenges and opportunities for innovation.</p>
      <p>By understanding the fundamentals and staying updated with the latest developments, you can make informed decisions about when and how to apply these concepts in your projects.</p>
    HTML
    published_at: (9 + i).days.ago,
    created_at: (9 + i).days.ago,
    updated_at: (9 + i).days.ago
  )
end

puts "Created #{Post.count} blog posts"
