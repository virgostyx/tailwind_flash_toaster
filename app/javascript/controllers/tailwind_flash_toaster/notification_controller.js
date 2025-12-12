import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static values = {
        delay: { type: Number, default: 5000 },
        animationDuration: { type: Number, default: 400 } // Matches CSS duration
    }

    connect() {
        // Start hidden (handled by CSS classes in view), then animate in
        requestAnimationFrame(() => {
            this.show()
        })

        // Auto-dismiss setup
        if (this.delayValue > 0) {
            this.timeout = setTimeout(() => {
                this.close()
            }, this.delayValue)
        }
    }

    show() {
        // Transition from: opacity-0 -translate-y-4
        // Transition to:   opacity-100 translate-y-0
        this.element.classList.remove('opacity-0', '-translate-y-4', 'scale-95')
        this.element.classList.add('opacity-100', 'translate-y-0', 'scale-100')
    }

    close(event) {
        if (event) event.preventDefault()

        // Animate out
        this.element.classList.remove('opacity-100', 'translate-y-0', 'scale-100')
        this.element.classList.add('opacity-0', '-translate-y-4', 'scale-95')

        // Remove from DOM after animation finishes
        setTimeout(() => {
            this.element.remove()
        }, this.animationDurationValue)
    }

    disconnect() {
        if (this.timeout) clearTimeout(this.timeout)
    }
}