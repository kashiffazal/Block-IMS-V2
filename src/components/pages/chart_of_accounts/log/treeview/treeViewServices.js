import { SortObjectAscending, SortArrayByKey } from '../../../../services';

export const SubGroupSetArr = (arr, data) => {
  // console.log(arr);
  // console.log(data);
  // return false;
  // console.log(arr['sub_group_name']);return false;
  (arr['sub_group_name'] && arr['sub_group_name'] !== '-') && arr['sub_group_name'].forEach((element, key) => {


    var subGroupName = arr['sub_group_name'];

    if (key === 0 && arr['sub_group_name'].length === 1) {
      if (!data[element]) { data[element] = []; }
      if (!data[element]['z0']) { data[element]['z0'] = []; }
      data[element]['z0'].push(arr);
    }//End if condition
    if (key === 1 && arr['sub_group_name'].length === 2) {
      if (!data[subGroupName[0]]) { data[subGroupName[0]] = []; }
      if (!data[subGroupName[0]][element]) { data[subGroupName[0]][element] = []; }
      if (!data[subGroupName[0]][element]['z0']) { data[subGroupName[0]][element]['z0'] = []; }
      data[subGroupName[0]][element]['z0'].push(arr);
    }//End if condition
    if (key === 2 && arr['sub_group_name'].length === 3) {
      if (!data[subGroupName[0]]) { data[subGroupName[0]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]]) { data[subGroupName[0]][subGroupName[1]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][element]) { data[subGroupName[0]][subGroupName[1]][element] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][element]['z0']) { data[subGroupName[0]][subGroupName[1]][element]['z0'] = []; }
      data[subGroupName[0]][subGroupName[1]][element]['z0'].push(arr);
    }//End if condition
    if (key === 3 && arr['sub_group_name'].length === 4) {
      if (!data[subGroupName[0]]) { data[subGroupName[0]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]]) { data[subGroupName[0]][subGroupName[1]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][element]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][element] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][element]['z0']) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][element]['z0'] = []; }
      data[subGroupName[0]][subGroupName[1]][subGroupName[2]][element]['z0'].push(arr);
    }//End if condition
    if (key === 4 && arr['sub_group_name'].length === 5) {
      if (!data[subGroupName[0]]) { data[subGroupName[0]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]]) { data[subGroupName[0]][subGroupName[1]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][element]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][element] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][element]['z0']) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][element]['z0'] = []; }
      data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][element]['z0'].push(arr);
    }//End if condition
    if (key === 5 && arr['sub_group_name'].length === 6) {
      if (!data[subGroupName[0]]) { data[subGroupName[0]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]]) { data[subGroupName[0]][subGroupName[1]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][element]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][element] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][element]['z0']) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][element]['z0'] = []; }
      data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][element]['z0'].push(arr);
    }//End if condition
    if (key === 6 && arr['sub_group_name'].length === 7) {
      if (!data[subGroupName[0]]) { data[subGroupName[0]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]]) { data[subGroupName[0]][subGroupName[1]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][element]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][element] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][element]['z0']) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][element]['z0'] = []; }
      data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][element]['z0'].push(arr);
    }//End if condition
    if (key === 7 && arr['sub_group_name'].length === 8) {
      if (!data[subGroupName[0]]) { data[subGroupName[0]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]]) { data[subGroupName[0]][subGroupName[1]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][element]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][element] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][element]['z0']) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][element]['z0'] = []; }
      data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][element]['z0'].push(arr);
    }//End if condition
    if (key === 8 && arr['sub_group_name'].length === 9) {
      if (!data[subGroupName[0]]) { data[subGroupName[0]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]]) { data[subGroupName[0]][subGroupName[1]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]][element]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]][element] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]][element]['z0']) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]][element]['z0'] = []; }
      data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]][element]['z0'].push(arr);
    }//End if condition
    if (key === 9 && arr['sub_group_name'].length === 10) {
      if (!data[subGroupName[0]]) { data[subGroupName[0]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]]) { data[subGroupName[0]][subGroupName[1]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]][subGroupName[8]]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]][subGroupName[8]] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]][subGroupName[8]][element]) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]][subGroupName[8]][element] = []; }
      if (!data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]][subGroupName[8]][element]['z0']) { data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]][subGroupName[8]][element]['z0'] = []; }
      data[subGroupName[0]][subGroupName[1]][subGroupName[2]][subGroupName[3]][subGroupName[4]][subGroupName[5]][subGroupName[6]][subGroupName[7]][subGroupName[8]][element]['z0'].push(arr);
    }//End if condition
  })
  return data;
}//End function


export const SortAllTreeviewAscending = (accountTypeList, treeView) => {

  accountTypeList.map(i => {
    var k = Object.keys(treeView).find(e => e === i.type);
    if (!k) { treeView[i.type] = []; }
    return false;
  });

  var k = SortObjectAscending(treeView);
  Object.keys(k).forEach((itemCat) => {
    k[itemCat] = SortObjectAscending(k[itemCat]);
    Object.keys(k[itemCat]).forEach((itemSubCat1) => {
      if (itemSubCat1 !== 'z0') {
        k[itemCat][itemSubCat1] = SortObjectAscending(k[itemCat][itemSubCat1]);
        Object.keys(k[itemCat][itemSubCat1]).forEach((itemSubCat2) => {
          if (itemSubCat2 !== 'z0') {
            k[itemCat][itemSubCat1][itemSubCat2] = SortObjectAscending(k[itemCat][itemSubCat1][itemSubCat2]);
            Object.keys(k[itemCat][itemSubCat1][itemSubCat2]).forEach((itemSubCat3) => {
              if (itemSubCat3 !== 'z0') {
                k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3] = SortObjectAscending(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3]);
                Object.keys(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3]).forEach((itemSubCat4) => {
                  if (itemSubCat4 !== 'z0') {
                    k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4] = SortObjectAscending(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4]);
                    Object.keys(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4]).forEach((itemSubCat5) => {
                      if (itemSubCat5 !== 'z0') {
                        k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5] = SortObjectAscending(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5]);
                        Object.keys(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5]).forEach((itemSubCat6) => {
                          if (itemSubCat6 !== 'z0') {
                            k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6] = SortObjectAscending(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6]);
                            Object.keys(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6]).forEach((itemSubCat7) => {
                              if (itemSubCat7 !== 'z0') {
                                k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7] = SortObjectAscending(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7]);
                                Object.keys(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7]).forEach((itemSubCat8) => {
                                  if (itemSubCat8 !== 'z0') {
                                    k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8] = SortObjectAscending(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8]);
                                    Object.keys(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8]).forEach((itemSubCat9) => {
                                      if (itemSubCat9 !== 'z0') {
                                        k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8][itemSubCat9] = SortObjectAscending(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8][itemSubCat9]);
                                        Object.keys(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8][itemSubCat9]).forEach((itemSubCat10) => {
                                          if (itemSubCat10 !== 'z0') {
                                            k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8][itemSubCat9][itemSubCat10] = SortObjectAscending(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8][itemSubCat9][itemSubCat10]);
                                          } else { k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8][itemSubCat9][itemSubCat10] = SortArrayByKey(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8][itemSubCat9][itemSubCat10], 'ac_name'); }//End if condition itemSubCat10
                                        })
                                      } else { k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8][itemSubCat9] = SortArrayByKey(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8][itemSubCat9], 'ac_name'); }//End if condition itemSubCat9
                                    })
                                  } else { k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8] = SortArrayByKey(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7][itemSubCat8], 'ac_name'); }//End if condition itemSubCat8
                                })
                              } else { k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7] = SortArrayByKey(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6][itemSubCat7], 'ac_name'); }//End if condition itemSubCat7
                            })
                          } else { k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6] = SortArrayByKey(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5][itemSubCat6], 'ac_name'); }//End if condition itemSubCat6
                        })
                      } else { k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5] = SortArrayByKey(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4][itemSubCat5], 'ac_name'); }//End if condition itemSubCat5
                    })
                  } else { k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4] = SortArrayByKey(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3][itemSubCat4], 'ac_name'); }//End if condition itemSubCat4
                })
              } else { k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3] = SortArrayByKey(k[itemCat][itemSubCat1][itemSubCat2][itemSubCat3], 'ac_name'); }//End if condition itemSubCat3
            })
          } else { k[itemCat][itemSubCat1][itemSubCat2] = SortArrayByKey(k[itemCat][itemSubCat1][itemSubCat2], 'ac_name'); }//End if condition itemSubCat2
        })
      } else { k[itemCat][itemSubCat1] = SortArrayByKey(k[itemCat][itemSubCat1], 'ac_name'); }//End if condition itemSubCat1
    })
  })
  // console.log(SortObjectAscending(k));
  return SortObjectAscending(k)
}//End function