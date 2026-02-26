import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["preview", "full"]
  static values = { expanded: Boolean }

  toggle() {
    this.expandedValue = !this.expandedValue
    this.previewTarget.style.display = this.expandedValue ? "none" : "block"
    this.fullTarget.style.display = this.expandedValue ? "block" : "none"

    // Remove empty state if present
    const empty = document.getElementById("empty-state")
    if (empty) empty.remove()
  }
}
