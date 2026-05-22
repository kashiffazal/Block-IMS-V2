import React, { Component } from 'react'
import { Tree } from 'antd';

const { TreeNode } = Tree;

class TreeViewRender extends Component {

  constructor(props) {
    super(props);
    this.state = {
      suffixStyle: { 'color': '#828282', 'fontStyle': 'italic', 'fontSize': '11px', 'position': 'relative', 'top': '-1px', 'paddingLeft': '5px' },
    }//End state
  }//End constructor

  setCatSuffix = (groupName) => {
    if (!this.props.suffix) {
      return groupName.split('%')[0];
    }
    // console.log(groupName);
    let suffixStyle = this.state.suffixStyle;
    let groupNameMod = groupName.split('%');
    if (groupNameMod[1]) {
      return this.props.suffix ? <span>{groupNameMod[0]}<span style={suffixStyle}>Category</span></span> : groupName;
    } else {
      // if (groupNameMod[2]) {
      //   return this.props.suffix ? <span>{groupNameMod[0]}<span style={suffixStyle}>Sub-Group</span></span> : groupNameMod[0];
      // } else {
      return this.props.suffix ? <span>{groupName}<span style={suffixStyle}>Group</span></span> : groupNameMod[0];
      // }
    }
  }

  render() {
    const treeViewData = this.props.data;
    const suffix = this.props.suffix;
    const suffixStyle = this.state.suffixStyle;
    const scs = this.setCatSuffix;
    // console.log(treeViewData);
    return (
      <div>
        {treeViewData &&
          <Tree onSelect={this.props.onSelect} showLine={true} defaultExpandedKeys={[]}>
            {Object.keys(treeViewData).map((item, key) => {
              return (
                <TreeNode title={item} key={key}>
                  {/*Nodes with group*/}
                  {Object.keys(treeViewData[item]).map((groupItem, groupKey) => {
                    return (
                      groupItem.trim() !== 'z0' &&
                      <TreeNode title={scs(groupItem)} key={key + '-' + groupKey}>
                        {/*Nodes with group*/}
                        {Object.keys(treeViewData[item][groupItem]).map((subGroupItem, subGroupKey) => {
                          return (
                            subGroupItem.trim() !== 'z0' &&
                            <TreeNode title={scs(subGroupItem)} key={key + '-' + groupKey + '-' + subGroupKey}>
                              {Object.keys(treeViewData[item][groupItem][subGroupItem]).map((subCatItemVal, subCatKeyVal) => {
                                var cat = treeViewData[item][groupItem][subGroupItem][subCatItemVal];
                                
                                return (
                                  subCatItemVal.trim() !== 'z0' &&
                                  <TreeNode title={scs(subCatItemVal)} key={key + '-' + groupKey + '-' + subGroupKey + '-' + subCatKeyVal}>
                                    {Object.keys(cat).map((cat1, catIndex1) => {
                                      return (
                                        cat1.trim() !== 'z0' &&
                                        <TreeNode title={scs(cat1)} key={key + '-' + groupKey + '-' + subGroupKey + '-' + subCatKeyVal + '-' + catIndex1}>
                                          {Object.keys(cat[cat1]).map((cat2, catIndex2) => {
                                            return (
                                              cat2.trim() !== 'z0' &&
                                              <TreeNode title={scs(cat2)} key={key + '-' + groupKey + '-' + subGroupKey + '-' + subCatKeyVal + '-' + catIndex1 + '-' + catIndex2}>
                                                {Object.keys(cat[cat1][cat2]).map((cat3, catIndex3) => {
                                                  return (
                                                    cat3.trim() !== 'z0' &&
                                                    <TreeNode title={scs(cat3)} key={key + '-' + groupKey + '-' + subGroupKey + '-' + subCatKeyVal + '-' + catIndex1 + '-' + catIndex2 + '-' + catIndex3}>
                                                      {Object.keys(cat[cat1][cat2][cat3]).map((cat4, catIndex4) => {
                                                        return (
                                                          cat4.trim() !== 'z0' &&
                                                          <TreeNode title={scs(cat4)} key={key + '-' + groupKey + '-' + subGroupKey + '-' + subCatKeyVal + '-' + catIndex1 + '-' + catIndex2 + '-' + catIndex3 + '-' + catIndex4}>
                                                            {Object.keys(cat[cat1][cat2][cat3][cat4]).map((cat5, catIndex5) => {
                                                              return (
                                                                cat5.trim() !== 'z0' &&
                                                                <TreeNode title={scs(cat5)} key={key + '-' + groupKey + '-' + subGroupKey + '-' + subCatKeyVal + '-' + catIndex1 + '-' + catIndex2 + '-' + catIndex3 + '-' + catIndex4 + '-' + catIndex5}>
                                                                  {Object.keys(cat[cat1][cat2][cat3][cat4][cat5]).map((cat6, catIndex6) => {
                                                                    return (
                                                                      cat6.trim() !== 'z0' &&
                                                                      <TreeNode title={scs(cat6)} key={key + '-' + groupKey + '-' + subGroupKey + '-' + subCatKeyVal + '-' + catIndex1 + '-' + catIndex2 + '-' + catIndex3 + '-' + catIndex4 + '-' + catIndex5 + '-' + catIndex6}>
                                                                        {Object.keys(cat[cat1][cat2][cat3][cat4][cat5][cat6]).map((cat7, catIndex7) => {
                                                                          return (
                                                                            cat7.trim() !== 'z0' &&
                                                                            <TreeNode title={scs(cat7)} key={key + '-' + groupKey + '-' + subGroupKey + '-' + subCatKeyVal + '-' + catIndex1 + '-' + catIndex2 + '-' + catIndex3 + '-' + catIndex4 + '-' + catIndex5 + '-' + catIndex6 + '-' + catIndex7}>
                                                                              {Object.keys(cat[cat1][cat2][cat3][cat4][cat5][cat6][cat7]).map((cat8, catIndex8) => {
                                                                                return (
                                                                                  cat8.trim() !== 'z0' &&
                                                                                  <TreeNode title={scs(cat8)} key={key + '-' + groupKey + '-' + subGroupKey + '-' + subCatKeyVal + '-' + catIndex1 + '-' + catIndex2 + '-' + catIndex3 + '-' + catIndex4 + '-' + catIndex5 + '-' + catIndex6 + '-' + catIndex7 + '-' + catIndex8}>
                                                                                    {Object.keys(cat[cat1][cat2][cat3][cat4][cat5][cat6][cat7][cat8]).map((cat9, catIndex9) => {
                                                                                      return (
                                                                                        cat9.trim() !== 'z0' &&
                                                                                        <TreeNode title={scs(cat9)} key={key + '-' + groupKey + '-' + subGroupKey + '-' + subCatKeyVal + '-' + catIndex1 + '-' + catIndex2 + '-' + catIndex3 + '-' + catIndex4 + '-' + catIndex5 + '-' + catIndex6 + '-' + catIndex7 + '-' + catIndex8 + '-' + catIndex9} />
                                                                                      )
                                                                                    })}
                                                                                    {Object.keys(cat[cat1][cat2][cat3][cat4][cat5][cat6][cat7][cat8]).map((subGroupItemC10, subGroupKey) => { return (subGroupItemC10.trim() === 'z0' && cat[cat1][cat2][cat3][cat4][cat5][cat6][cat7][cat8][subGroupItemC10].map((item, subGroupDashKey) => { return (<TreeNode title={(suffix && item.ac_category_ref_id) ? <span>{item.ac_name}<span style={suffixStyle}>{item.category_name}</span></span> : item.ac_name} key={'id%' + item.id + '-' + key + '-' + groupKey + '-' + subGroupKey + '-' + subGroupDashKey} />) })) })}End Object.key for sub group
                                                                                  </TreeNode>
                                                                                )
                                                                              })}
                                                                              {Object.keys(cat[cat1][cat2][cat3][cat4][cat5][cat6][cat7]).map((subGroupItemC9, subGroupKey) => { return (subGroupItemC9.trim() === 'z0' && cat[cat1][cat2][cat3][cat4][cat5][cat6][cat7][subGroupItemC9].map((item, subGroupDashKey) => { return (<TreeNode title={(suffix && item.ac_category_ref_id) ? <span>{item.ac_name}<span style={suffixStyle}>{item.category_name}</span></span> : item.ac_name} key={'id%' + item.id + '-' + key + '-' + groupKey + '-' + subGroupKey + '-' + subGroupDashKey} />) })) })}End Object.key for sub group
                                                                            </TreeNode>
                                                                          )
                                                                        })}
                                                                        {Object.keys(cat[cat1][cat2][cat3][cat4][cat5][cat6]).map((subGroupItemC8, subGroupKey) => { return (subGroupItemC8.trim() === 'z0' && cat[cat1][cat2][cat3][cat4][cat5][cat6][subGroupItemC8].map((item, subGroupDashKey) => { return (<TreeNode title={(suffix && item.ac_category_ref_id) ? <span>{item.ac_name}<span style={suffixStyle}>{item.category_name}</span></span> : item.ac_name} key={'id%' + item.id + '-' + key + '-' + groupKey + '-' + subGroupKey + '-' + subGroupDashKey} />) })) })}End Object.key for sub group
                                                                      </TreeNode>
                                                                    )
                                                                  })}
                                                                  {Object.keys(cat[cat1][cat2][cat3][cat4][cat5]).map((subGroupItemC7, subGroupKey) => { return (subGroupItemC7.trim() === 'z0' && cat[cat1][cat2][cat3][cat4][cat5][subGroupItemC7].map((item, subGroupDashKey) => { return (<TreeNode title={(suffix && item.ac_category_ref_id) ? <span>{item.ac_name}<span style={suffixStyle}>{item.category_name}</span></span> : item.ac_name} key={'id%' + item.id + '-' + key + '-' + groupKey + '-' + subGroupKey + '-' + subGroupDashKey} />) })) })}End Object.key for sub group
                                                                </TreeNode>
                                                              )
                                                            })}
                                                            {Object.keys(cat[cat1][cat2][cat3][cat4]).map((subGroupItemC6, subGroupKey) => { return (subGroupItemC6.trim() === 'z0' && cat[cat1][cat2][cat3][cat4][subGroupItemC6].map((item, subGroupDashKey) => { return (<TreeNode title={(suffix && item.ac_category_ref_id) ? <span>{item.ac_name}<span style={suffixStyle}>{item.category_name}</span></span> : item.ac_name} key={'id%' + item.id + '-' + key + '-' + groupKey + '-' + subGroupKey + '-' + subGroupDashKey} />) })) })}End Object.key for sub group
                                                          </TreeNode>
                                                        )
                                                      })}
                                                      {Object.keys(cat[cat1][cat2][cat3]).map((subGroupItemC5, subGroupKey) => { return (subGroupItemC5.trim() === 'z0' && cat[cat1][cat2][cat3][subGroupItemC5].map((item, subGroupDashKey) => { return (<TreeNode title={(suffix && item.ac_category_ref_id) ? <span>{item.ac_name}<span style={suffixStyle}>{item.category_name}</span></span> : item.ac_name} key={'id%' + item.id + '-' + key + '-' + groupKey + '-' + subGroupKey + '-' + subGroupDashKey} />) })) })}End Object.key for sub group
                                                    </TreeNode>
                                                  )
                                                })}
                                                {Object.keys(cat[cat1][cat2]).map((subGroupItemC4, subGroupKey) => { return (subGroupItemC4.trim() === 'z0' && cat[cat1][cat2][subGroupItemC4].map((item, subGroupDashKey) => { return (<TreeNode title={(suffix && item.ac_category_ref_id) ? <span>{item.ac_name}<span style={suffixStyle}>{item.category_name}</span></span> : item.ac_name} key={'id%' + item.id + '-' + key + '-' + groupKey + '-' + subGroupKey + '-' + subGroupDashKey} />) })) })}{/*End Object.key for sub group*/}
                                              </TreeNode>
                                            )
                                          })}
                                          {Object.keys(cat[cat1]).map((subGroupItemC3, subGroupKey) => { return (subGroupItemC3.trim() === 'z0' && cat[cat1][subGroupItemC3].map((item, subGroupDashKey) => { return (<TreeNode title={(suffix && item.ac_category_ref_id) ? <span>{item.ac_name}<span style={suffixStyle}>{item.category_name}</span></span> : item.ac_name} key={'id%' + item.id + '-' + key + '-' + groupKey + '-' + subGroupKey + '-' + subGroupDashKey} />) })) })}{/*End Object.key for sub group*/}
                                        </TreeNode>
                                      )
                                    })}
                                    {Object.keys(cat).map((subGroupItemC2, subGroupKey) => { return (subGroupItemC2.trim() === 'z0' && cat[subGroupItemC2].map((item, subGroupDashKey) => { return (<TreeNode title={(suffix && item.ac_category_ref_id) ? <span>{item.ac_name}<span style={suffixStyle}>{item.category_name}</span></span> : item.ac_name} key={'id%' + item.id + '-' + key + '-' + groupKey + '-' + subGroupKey + '-' + subGroupDashKey} />) })) })}{/*End Object.key for sub group*/}
                                  </TreeNode>
                                )//End return
                              })}{/*End Object.key for sub group*/}
                              {Object.keys(treeViewData[item][groupItem][subGroupItem]).map((subGroupItemC1, subGroupKey) => { return (subGroupItemC1.trim() === 'z0' && treeViewData[item][groupItem][subGroupItem][subGroupItemC1].map((item, subGroupDashKey) => { return (<TreeNode title={(suffix && item.ac_category_ref_id) ? <span>{item.ac_name}<span style={suffixStyle}>{item.category_name}</span></span> : item.ac_name} key={'id%' + item.id + '-' + key + '-' + groupKey + '-' + subGroupKey + '-' + subGroupDashKey} />) })) })}{/*End Object.key for sub group*/}
                            </TreeNode>
                          )
                        })
                        }{/*End Object.key for sub group*/}
                        {/*Nodes without sub-group*/}
                        {Object.keys(treeViewData[item][groupItem]).map((subGroupItem, subGroupKey) => { return (subGroupItem.trim() === 'z0' && treeViewData[item][groupItem][subGroupItem].map((item, subGroupDashKey) => { return (<TreeNode title={(suffix && item.ac_category_ref_id) ? <span>{item.ac_name}<span style={suffixStyle}>{item.category_name}</span></span> : item.ac_name} key={'id%' + item.id + '-' + key + '-' + groupKey + '-' + subGroupKey + '-' + subGroupDashKey} />) })) })}{/*End Object.key for sub group*/}
                      </TreeNode>
                    )
                  })}{/*End Object.key for Group*/}
                  {/*Nodes without group*/}
                  {Object.keys(treeViewData[item]).map((groupItem, catKey) => { return (groupItem.trim() === 'z0' && treeViewData[item][groupItem].map((item, key) => { return (<TreeNode title={(suffix && item.ac_category_ref_id) ? <span>{item.ac_name}<span style={suffixStyle}>{item.category_name}</span></span> : item.ac_name} key={'id%' + item.id + '-' + key + '-' + catKey} />) })) })}
                </TreeNode>/*End main type node*/
              )/*End Main type map return*/
            })}{/*End Main type map*/}
          </Tree>
        }
      </div>
    )//return
  }//End render
}//End class
export default TreeViewRender;