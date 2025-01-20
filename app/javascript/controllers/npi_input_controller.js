import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["input"];

  initialize() {
    this.inputTarget.addEventListener("input", () => this.validateInput());
  }

  validateInput() {
    const input = this.inputTarget;

    if (input.validity.valid) {
      input.style.borderColor = "green"; 
    } else {
      input.style.borderColor = "red"; 
    }
  }
}
