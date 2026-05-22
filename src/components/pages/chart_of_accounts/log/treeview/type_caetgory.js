import React, { Component } from 'react';
// import { SortObjectAscending } from '../../../../services';
import { SubGroupSetArr, SortAllTreeviewAscending } from './treeViewServices';
import TreeViewRender from './partial/treeViewRender';

// const { TreeNode } = Tree;

class TreeViewTypeCategory extends Component {
  constructor(props) {
    super(props);
    this.state = { treeViewData: null }//End state
  }//End constructor

  setTreeViewArr = (data) => {
    //let data = { ...this.props.data };
    let treeView = [];
    var catSuffix = '%catsuffix';
    for (var i = 0; i < Object.keys(data).length; i++) {
      //console.log(data[i]);
      if (data[i]['category_name'] === 'z0') {

        if (data[i]['group_name'] === 'z0') {
          if (!treeView[data[i]['type']]) { treeView[data[i]['type']] = []; }
          if (!treeView[data[i]['type']]['z0']) { treeView[data[i]['type']]['z0'] = []; }
          treeView[data[i]['type']]['z0'].push(data[i]);
        } else {
          if (data[i]['sub_group_name'] === 'z0') {
            if (!treeView[data[i]['type']]) { treeView[data[i]['type']] = []; }
            if (!treeView[data[i]['type']][data[i]['group_name']]) { treeView[data[i]['type']][data[i]['group_name']] = []; }
            if (!treeView[data[i]['type']][data[i]['group_name']]['z0']) { treeView[data[i]['type']][data[i]['group_name']]['z0'] = []; }
            treeView[data[i]['type']][data[i]['group_name']]['z0'].push(data[i]);
          } else {
            if (!treeView[data[i]['type']]) { treeView[data[i]['type']] = []; }
            if (!treeView[data[i]['type']][data[i]['group_name']]) { treeView[data[i]['type']][data[i]['group_name']] = []; }
            treeView[data[i]['type']][data[i]['group_name']] = SubGroupSetArr(data[i], treeView[data[i]['type']][data[i]['group_name']]);
          }//End if condition
        }//End if condition


      } else {

        if (data[i]['group_name'] === 'z0') {
          if (!treeView[data[i]['type']]) { treeView[data[i]['type']] = []; }
          if (!treeView[data[i]['type']][data[i]['category_name'] + catSuffix]) { treeView[data[i]['type']][data[i]['category_name'] + catSuffix] = []; }
          if (!treeView[data[i]['type']][data[i]['category_name'] + catSuffix]['z0']) { treeView[data[i]['type']][data[i]['category_name'] + catSuffix]['z0'] = []; }
          treeView[data[i]['type']][data[i]['category_name'] + catSuffix]['z0'].push(data[i]);
        } else {
          if (data[i]['sub_group_name'] === 'z0') {
            if (!treeView[data[i]['type']]) { treeView[data[i]['type']] = []; }
            if (!treeView[data[i]['type']][data[i]['category_name'] + catSuffix]) { treeView[data[i]['type']][data[i]['category_name'] + catSuffix] = []; }
            if (!treeView[data[i]['type']][data[i]['category_name'] + catSuffix][data[i]['group_name']]) { treeView[data[i]['type']][data[i]['category_name'] + catSuffix][data[i]['group_name']] = []; }
            if (!treeView[data[i]['type']][data[i]['category_name'] + catSuffix][data[i]['group_name']]['z0']) { treeView[data[i]['type']][data[i]['category_name'] + catSuffix][data[i]['group_name']]['z0'] = []; }
            treeView[data[i]['type']][data[i]['category_name'] + catSuffix][data[i]['group_name']]['z0'].push(data[i]);
          } else {
            if (!treeView[data[i]['type']]) { treeView[data[i]['type']] = []; }
            if (!treeView[data[i]['type']][data[i]['category_name'] + catSuffix]) { treeView[data[i]['type']][data[i]['category_name'] + catSuffix] = []; }
            if (!treeView[data[i]['type']][data[i]['category_name'] + catSuffix][data[i]['group_name']]) { treeView[data[i]['type']][data[i]['category_name'] + catSuffix][data[i]['group_name']] = []; }
            treeView[data[i]['type']][data[i]['category_name'] + catSuffix][data[i]['group_name']] = SubGroupSetArr(data[i], treeView[data[i]['type']][data[i]['category_name'] + catSuffix][data[i]['group_name']]);
          }//End if condition
        }//End if condition

      }//End if condition
    }//End for loop

    // this.props.accountTypeList.map(i => {
    //   var k = Object.keys(treeView).find(e => e === i.type);
    //   if (!k) { treeView[i.type] = []; }
    // });
    // this.setState({ treeViewData: SortObjectAscending(treeView) });
    this.setState({ treeViewData: SortAllTreeviewAscending(this.props.accountTypeList, treeView) });


  }//End function



  render() {
    return (
      <TreeViewRender data={this.state.treeViewData} onSelect={this.props.onSelect} suffix={this.props.categorySuffix} withCat={this.props.withCat} />
    );//End return
  }//End render
  componentDidMount() {
    this.setTreeViewArr(this.props.data);
  }//End componentDidMount
  componentDidUpdate(prevProps) { if (prevProps.data !== this.props.data) { this.setTreeViewArr(this.props.data); } }//End componentDidMount
}//End class

export default TreeViewTypeCategory;