import { LightningElement, api, track } from "lwc";

export default class CounselingRequest extends LightningElement {
  @api
  get readOnly() {
    return this._readOnly;
  }
  set readOnly(value) {
    this._readOnly = value;
  }
  _readOnly = false;
  _value;

  @api
  get value() {
    return this._value;
  }

  set value(value) {
    this._value = value;
  }

  @track troubles = [
    { name: "trouble01", label: "乾燥", value: false },
    { name: "trouble02", label: "脂っぽさ（頬・口元）", value: false },
    { name: "trouble03", label: "脂っぽさ（おでこ・鼻）", value: false },
    { name: "trouble04", label: "日焼け", value: false },
    { name: "trouble05", label: "シミ・そばかす", value: false },
    { name: "trouble06", label: "肌のハリ", value: false },
    { name: "trouble07", label: "目の下のクマ", value: false },
    { name: "trouble08", label: "ニキビ", value: false },
    { name: "trouble09", label: "毛穴", value: false },
    { name: "trouble10", label: "頬の赤み", value: false }
  ];

  @track wants = [
    { name: "want01", label: "肌のうるおいがほしい", value: false },
    { name: "want02", label: "肌のハリがほしい", value: false },
    { name: "want03", label: "ブライトニングしたい", value: false },
    { name: "want04", label: "シミやくすみを改善したい", value: false },
    { name: "want05", label: "シミやくすみを予防したい", value: false },
    { name: "want06", label: "毛穴を目立たなくしたい", value: false },
    { name: "want07", label: "ニキビ予防・ケアがしたい", value: false }
  ];

  trouble01;
  trouble02;
  trouble03;
  trouble04;
  trouble05;
  trouble06;
  trouble07;
  trouble08;
  trouble09;
  trouble10;
  want01;
  want02;
  want03;
  want04;
  want05;
  want06;
  want07;

  connectedCallback() {
    if (this.value) {
      this.trouble01 = this.value?.trouble01 || false;
      this.trouble02 = this.value?.trouble02 || false;
      this.trouble03 = this.value?.trouble03 || false;
      this.trouble04 = this.value?.trouble04 || false;
      this.trouble05 = this.value?.trouble05 || false;
      this.trouble06 = this.value?.trouble06 || false;
      this.trouble07 = this.value?.trouble07 || false;
      this.trouble08 = this.value?.trouble08 || false;
      this.trouble09 = this.value?.trouble09 || false;
      this.trouble10 = this.value?.trouble10 || false;
      this.want01 = this.value?.want01 || false;
      this.want02 = this.value?.want02 || false;
      this.want03 = this.value?.want03 || false;
      this.want04 = this.value?.want04 || false;
      this.want05 = this.value?.want05 || false;
      this.want06 = this.value?.want06 || false;
      this.want07 = this.value?.want07 || false;
    }
  }

  handleInputChange(event) {
    event.stopPropagation();
    const { name, checked, value } = event.target;
    this[name] = checked !== undefined ? checked : value;

    this.dispatchEvent(
      new CustomEvent("valuechange", {
        detail: {
          value: {
            trouble01: this.trouble01,
            trouble02: this.trouble02,
            trouble03: this.trouble03,
            trouble04: this.trouble04,
            trouble05: this.trouble05,
            trouble06: this.trouble06,
            trouble07: this.trouble07,
            trouble08: this.trouble08,
            trouble09: this.trouble09,
            trouble10: this.trouble10,
            want01: this.want01,
            want02: this.want02,
            want03: this.want03,
            want04: this.want04,
            want05: this.want05,
            want06: this.want06,
            want07: this.want07
          }
        }
      })
    );
  }
}