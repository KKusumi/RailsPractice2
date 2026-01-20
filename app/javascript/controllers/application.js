import { Application } from "@hotwired/stimulus"
import * as Turbo from "@hotwired/turbo-rails";

const application = Application.start()
window.Stimulus = application

// コントローラを接続
import HelloController from "controllers/hello_controller"
application.register("hello", HelloController)

// Configure Stimulus development experience
application.debug = false
window.Stimulus = application

export { application }
