import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["output"];
  max = 100;
  counter = 0;

  connect() {
    console.log("Hello controller connected!");
    this.outputTarget.textContent = "Hello World!";
  }

  update(event) {
    this.max = event.target.value;
  }

  // <button data-action="click->hello#doit"></button>によって、ボタンクリック時にこのdoitが呼ばれるようになっている
  doit() {
    let total = 0;
    for (let i = 0; i <= this.max; i++) {
      total += i;
    }

    // outputTargetはStimulusによって作成される
    // Controllerにtargetsが用意されていると、その値を元にtarget名Targetという名前のプロパティを生成し、そこに指定したTargetの要素を割り当てる
    this.outputTarget.textContent = "total: " + total;
  }
}
