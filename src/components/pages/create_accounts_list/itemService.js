const ListServices = {
  resetRow: (data, listData) => {
    listData = [...listData];
    var dataIndex = listData.findIndex(x => x.id === data.id);
    listData[dataIndex] = { ...listData[dataIndex], ...data };
    return listData;
  },//End function

  resetList: (data, listData) => {
    listData = [...listData];
    data.key = (listData.length + 1);//Total key of list +1
    listData.unshift(data);
    return listData;
  },//End function

  getJointCategoryNameByIds: (ids, catList) => {
    if (!(ids.length > 0)) return '-';
    var res = [];
    ids.forEach((i, k) => {
      catList.forEach((a, b) => {
        if (i === a.value) { res.push(a.label); }
      })
    });
    return res.join(', ');
  }//End function

}//End Services

export default ListServices;
