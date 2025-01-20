import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="alerts"
export default class extends Controller {
  static values = {
    after: Number,
  };

  connect() {
    setTimeout(this.remove.bind(this), this.afterValue);
  }

  remove() {
    this.element.remove();
  }
}
