import React, { Component } from 'react'
import { Tree, Popconfirm } from 'antd';

const { TreeNode } = Tree;

class ViewDetails extends Component {
  render() {
    const pr = this.props;
    // console.log(pr.data)
    return (
      <div className="main-group-view-ul-container">
        {pr.viewType === 'ac_wise' &&

          <React.Fragment>
            <Tree showLine defaultExpandAll={true}>
              {pr.data.map((i, k) => {
                return (
                  <TreeNode title={i.name} key={i.name + k}>
                    {i.group &&
                      Object.keys(i.group).map((g, kg) => {
                        return (
                          <TreeNode
                            title={
                              <span className="tr-btn">
                                <div>
                                  {i.group[g].group_name.name}
                                </div>
                                <Popconfirm
                                  title="Are you sure to delete this group?"
                                  onConfirm={() => pr.rag(i.group[g].group_name.id, i.id, false, 'false')} okText="Yes" cancelText="No"
                                >
                                  <button className="btnToLink" ><i className="lar la-times-circle"/></button>
                                </Popconfirm>
                              </span>
                            } key={i.group[g].group_name.name + kg}>
                            {i.group[g].sub_group &&
                              Object.keys(i.group[g].sub_group).map((sg, sgk) => {
                                return (
                                  <TreeNode
                                    title={
                                      <span className="tr-btn">
                                        <div>
                                          {i.group[g].sub_group[sg].name}
                                        </div>
                                        <Popconfirm
                                          title="Are you sure to delete this sub group?"
                                          onConfirm={() => pr.rag(i.group[g].group_name.id, i.id, i.group[g].sub_group[sg].id, 'false')} okText="Yes" cancelText="No"
                                        >
                                          <button className="btnToLink" ><i className="lar la-times-circle"/></button>
                                        </Popconfirm>
                                      </span>
                                    }
                                    key={i.group[g].sub_group[sg].name + sgk} />
                                )
                              })}
                          </TreeNode>
                        )
                      })}
                  </TreeNode>
                )
              })}
            </Tree>


            {/* <ul className="main-group-view-ul-container">
              {pr.data.map((i, k) => {
                return (
                  <li key={k}>
                    {i.name}
                    {i.group &&
                      <ul className="sub-group">
                        {Object.keys(i.group).map((g, kg) => {
                          return (
                            <li key={kg}>
                              {i.group[g].group_name.name}
                              {i.group[g].sub_group &&
                                <ul className="coa">
                                  {Object.keys(i.group[g].sub_group).map((sg, sgk) => {
                                    return (<li key={sgk}>{i.group[g].sub_group[sg].name}</li>)
                                  })}
                                </ul>
                              }
                            </li>
                          )
                        })}
                      </ul>
                    }
                  </li>
                )
              })}
            </ul> */}
          </React.Fragment>
        }

        {pr.viewType === 'gr_wise' &&
          <React.Fragment>
            <Tree showLine defaultExpandAll={true}>
              {pr.data.map((i, k) => {
                return (
                  <TreeNode title={i.name} key={i.name + k}>
                    {i.sub_group &&
                      Object.keys(i.sub_group).map((g, kg) => {
                        return (
                          <TreeNode
                            title={
                              <span className="tr-btn">
                                <div>
                                  {i.sub_group[g].name}
                                </div>
                                <Popconfirm
                                  title="Are you sure to delete this group?"
                                  onConfirm={() => pr.rag(i.id, 'false', i.sub_group[g].id, 'true')} okText="Yes" cancelText="No"
                                >
                                  <button className="btnToLink" ><i className="lar la-times-circle"/></button>
                                </Popconfirm>
                              </span>}
                            key={i.sub_group[g].name + kg}>
                            {i.sub_group[g].coa &&
                              Object.keys(i.sub_group[g].coa).map((sg, sgk) => {
                                return (<TreeNode
                                  title={
                                    <span className="tr-btn">
                                      <div>
                                        {i.sub_group[g].coa[sg].name}
                                      </div>
                                      <Popconfirm
                                        title="Are you sure to delete this account from group?"
                                        onConfirm={() => pr.rag(i.id, i.sub_group[g].coa[sg].id, i.sub_group[g].id, 'false')} okText="Yes" cancelText="No"
                                      >
                                        <button className="btnToLink" ><i className="lar la-times-circle"/></button>
                                      </Popconfirm>
                                    </span>}
                                  key={i.sub_group[g].coa[sg].name + sgk} />)
                              })}
                          </TreeNode>
                        )
                      })
                    }
                    {i.coa &&
                      Object.keys(i.coa).map((c, ck) => {
                        return (<TreeNode
                          title={
                            <span className="tr-btn">
                              <div>
                                {i.coa[c].name}
                              </div>
                              <Popconfirm
                                title="Are you sure to delete this account from group?"
                                onConfirm={() => pr.rag(i.id, i.coa[c].id, 'false', 'false')} okText="Yes" cancelText="No"
                              >
                                <button className="btnToLink" ><i className="lar la-times-circle"/></button>
                              </Popconfirm>
                            </span>}
                          key={i.coa[c].name + ck} />)
                      })
                    }
                  </TreeNode>
                )
              })}
            </Tree>
            {/* <ul className="main-group-view-ul-container">
              {pr.data.map((i, k) => {
                return (
                  <li key={k}>
                    {i.name}
                    {i.sub_group &&
                      <ul className="sub-group">
                        {Object.keys(i.sub_group).map((g, kg) => {
                          return (
                            <li key={kg}>
                              {i.sub_group[g].name}
                              {i.sub_group[g].coa &&
                                <ul className="coa">
                                  {Object.keys(i.sub_group[g].coa).map((sg, sgk) => {
                                    return (<li key={sgk}>{i.sub_group[g].coa[sg].name}</li>)
                                  })}
                                </ul>
                              }
                            </li>
                          )
                        })}
                      </ul>
                    }
                    {i.coa &&
                      <ul className="coa">
                        {Object.keys(i.coa).map((c, ck) => {
                          return (<li key={ck}>{i.coa[c].name}</li>)
                        })}
                      </ul>}
                  </li>
                )
              })}
            </ul> */}
          </React.Fragment>
        }
      </div>
    )//En dreturn
  }//End render
}//End class
export default ViewDetails