@Observed
export default class NavigationItemModel{
  name?:string
  icon?:Resource
  open?:boolean

  constructor(name?:string,icon?:Resource,open?:boolean) {
    this.name = name;
    this.icon = icon;
    this.open = open;
  }
}