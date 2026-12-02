import Component from "@glimmer/component";
import { fn } from "@ember/helper";
import { on } from "@ember/modifier";
import { action } from "@ember/object";
import { isValidHex, normalizeHex } from "discourse/lib/color-transformations";
import { i18n } from "discourse-i18n";

function pickerValue(hex) {
  return isValidHex(hex) ? `#${normalizeHex(hex)}` : "#000000";
}

export default class ColorSchemeEditor extends Component {
  @action
  setHex(color, event) {
    color.set("hex", event.target.value.replace(/^#/, ""));
  }

  @action
  revert(color) {
    color.revert();
  }

  @action
  undo(color) {
    color.undo();
  }

  <template>
    {{#if @colors.length}}
      <table class="table colors">
        <thead>
          <tr>
            <th></th>
            <th class="hex">{{i18n "admin.customize.color"}}</th>
            <th></th>
          </tr>
        </thead>
        <tbody>
          {{#each @colors as |c|}}
            <tr
              class="{{if c.changed 'changed'}}
                {{if c.valid 'valid' 'invalid'}}"
            >
              <td class="name" title={{c.name}}>
                <b>{{c.translatedName}}</b>
                <br />
                <span class="description">{{c.description}}</span>
              </td>
              <td class="hex">
                <div class="color-picker">
                  <span class="add-on">#</span>
                  <input
                    {{on "input" (fn this.setHex c)}}
                    value={{c.hex}}
                    type="text"
                    class="hex-input"
                  />
                  <input
                    {{on "input" (fn this.setHex c)}}
                    value={{pickerValue c.hex}}
                    type="color"
                    class="picker"
                  />
                </div>
              </td>
              <td class="actions">
                <button
                  {{on "click" (fn this.revert c)}}
                  type="button"
                  class="btn revert {{unless c.savedIsOverriden 'invisible'}}"
                >
                  {{i18n "revert"}}
                </button>
                <button
                  {{on "click" (fn this.undo c)}}
                  type="button"
                  class="btn undo {{unless c.changed 'invisible'}}"
                >
                  {{i18n "undo"}}
                </button>
              </td>
            </tr>
          {{/each}}
        </tbody>
      </table>
    {{else}}
      <p>{{i18n "search.no_results"}}</p>
    {{/if}}
  </template>
}
