@Observed
export default class IndexTabModel{
  name?:string
  icon?:Resource
  active?:boolean

  constructor(name?:string,icon?:Resource,active?:boolean) {
    this.name = name;
    this.icon = icon;
    this.active = active;
  }
}