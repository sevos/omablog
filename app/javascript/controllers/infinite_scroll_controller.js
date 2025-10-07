import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["sentinel", "posts"]
  static values = {
    nextPage: String,
    loading: { type: Boolean, default: false }
  }

  connect() {
    this.observer = new IntersectionObserver(
      (entries) => this.handleIntersection(entries),
      {
        root: null,
        rootMargin: "200px", // Start loading when sentinel is 200px from viewport
        threshold: 0
      }
    )

    if (this.hasSentinelTarget) {
      this.observer.observe(this.sentinelTarget)
    }
  }

  disconnect() {
    if (this.observer) {
      this.observer.disconnect()
    }
  }

  handleIntersection(entries) {
    entries.forEach(entry => {
      if (entry.isIntersecting && !this.loadingValue && this.nextPageValue) {
        this.loadMore()
      }
    })
  }

  async loadMore() {
    if (this.loadingValue || !this.nextPageValue) return

    this.loadingValue = true

    try {
      const response = await fetch(this.nextPageValue, {
        headers: {
          "Accept": "text/vnd.turbo-stream.html"
        }
      })

      if (response.ok) {
        const html = await response.text()
        Turbo.renderStreamMessage(html)
      }
    } catch (error) {
      console.error("Error loading more posts:", error)
    } finally {
      this.loadingValue = false
    }
  }

  updateNextPage(event) {
    const nextPage = event.detail.nextPage
    this.nextPageValue = nextPage || ""

    // If no more pages, stop observing
    if (!nextPage && this.hasSentinelTarget) {
      this.observer.unobserve(this.sentinelTarget)
    }
  }
}
