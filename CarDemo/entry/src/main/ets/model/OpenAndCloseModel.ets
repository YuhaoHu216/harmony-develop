@Observed
export default class OpenAndCloseModel{
  name?:string
  icon?:Resource
  open?:boolean

  constructor(name?:string,icon?:Resource,open?:boolean) {
    this.name = name;
    this.icon = icon;
    this.open = open;
  }
}