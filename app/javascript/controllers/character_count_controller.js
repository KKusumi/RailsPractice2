import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="character-count"
export default class extends Controller {
  static target = ["source", "display"]

  connect() {
    this.updateCount()
  }

  // source（textarea）の入力イベントで呼び出される
  updateCount() {
    const count = this.sourceTarget.value.length;
    this.displayTarget.textContent = "現在", + count + "文字";
  }

  // textareaの入力イベントで実行
  sourceTargetConnected(element) {
    element.addEventListener("input", this.updateCount.bind(this));
  }

  // 必要に応じて接続解除のイベントも実装
  sourceTargetDisconnected(element) {
    element.removeEventListener("input", this.updateCount.bind(this));
  }
}
