// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
// turboを有効化する。これによって、指定しない限りTurbo形式でのアクセスになる。
import { Application } from "@hotwired/stimulus";
import * as Turbo from "@hotwired/turbo-rails";
import CharacterCountController from "controller/character_count_controller"

const application = Application.start();
window.Stimulus = application
application.register("character-count", CharacterCountController)