import { fillIn, render } from "@ember/test-helpers";
import { module, test } from "qunit";
import ColorSchemeColor from "discourse/admin/models/color-scheme-color";
import { setupRenderingTest } from "discourse/tests/helpers/component-test";
import ColorSchemeEditor from "discourse/plugins/discourse-theme-creator/discourse/components/color-scheme-editor";

module("Integration | Component | ColorSchemeEditor", function (hooks) {
  setupRenderingTest(hooks);

  test("edits a color's hex", async function (assert) {
    const color = ColorSchemeColor.create({
      name: "primary",
      hex: "222222",
      default_hex: "222222",
    });
    const colors = [color];

    await render(<template><ColorSchemeEditor @colors={{colors}} /></template>);

    assert.dom(".hex-input").hasValue("222222");
    assert.dom(".picker").hasValue("#222222");

    await fillIn(".hex-input", "#fff");
    assert.strictEqual(color.hex, "fff", "strips the leading #");
    assert.dom(".picker").hasValue("#ffffff");
    assert.dom("tr.valid.changed").exists();

    await fillIn(".hex-input", "ffff");
    assert.dom("tr.invalid").exists();

    await fillIn(".picker", "#00ff00");
    assert.strictEqual(color.hex, "00ff00");
    assert.dom(".hex-input").hasValue("00ff00");
    assert.strictEqual(color.brightness, 150);
  });
});
