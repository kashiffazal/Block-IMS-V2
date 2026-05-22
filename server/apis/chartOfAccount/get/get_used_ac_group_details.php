<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  $data = $_POST;
  $data['data'] = @json_decode($data['data'],true);
  //print_r($data);die();

  $groupId = @$data['groupId'];
  $data = @$data['data'];
  $responseType = '';

  #Get all group data from DB
  $res = dbQuery("SELECT id,group_name,ids_as_sub_group,coa_ids FROM $report_ac_group_table");
  $groupArr = $res['data'];
  #Create separate array for group name and id for using in Sub-Group
  $groupNameAndIdById = array();
  foreach($groupArr as $v){$groupNameAndIdById[$v['id']] = array('id' => $v['id'],'name' => $v['group_name']);}//End foreach

  if($data){
    #Create Final array for front-end
    $arr = array();
    foreach($data as $k => $vl){
      $arr[$k]['name'] = $vl['name'];
      $arr[$k]['id'] = $vl['id'];
      foreach($groupArr as $i => $gr){
        if(in_array($vl['id'],explode(',',$gr['coa_ids']))){
          $arr[$k]['group'][$i]['group_name'] = array('id' => $gr['id'],'name' => $gr['group_name']);
          if($gr['coa_ids']){
            #Getting Sub Catagories
            $subGroup = explode('%',$gr['ids_as_sub_group']);
            foreach($subGroup as $z){
              $z = explode('=>',$z);
              if($vl['id'] == $z[0]){
                $z = str_replace(array('(',')'),array('',''),$z[1]);
                $z = explode(',',$z);
                foreach($z as $gid){$arr[$k]['group'][$i]['sub_group'][] = $groupNameAndIdById[$gid];}//End foreach
              }//End if condition
            }//End if foreach
          }else{
            $arr[$k]['group'][$i]['sub_group'] = array();
          }//End if condition
        }//End if condition
      }//End foreach
    }//End foreach
    $responseType = 'ac_wise';
    //print_rp($arr);
  }//End if condition

  if($groupId){
    //$ids = array('1');
    $ids = explode(',',$groupId);

    #Getting required COA name and id ----------------------------------#
    $coaIds = array();
    foreach($ids as $idKey => $id){foreach($groupArr as $v){if($v['id'] == $id){$coaIds[] = $v['coa_ids'];}}}//End foreach
    $coaIds = implode(',',array_unique(explode(',',implode(',',$coaIds))));
    $res = dbQuery("SELECT id,ac_name FROM $coa_table WHERE id IN ($coaIds)");
    $res = @$res['data'] ? $res['data'] : array();
    $coaIds = array();
    foreach($res as $v){$coaIds[$v['id']] = array('id' => $v['id'], 'name' => $v['ac_name']);}//End foreach
    //print_r($coaIds);
    #--------------------------------------------------------------------#

    $arr = array();
    foreach($ids as $idKey => $id){
      foreach($groupArr as $v){
        if($id === $v['id']){
          $arr[$idKey]['name'] = $v['group_name'];
          $arr[$idKey]['id'] = $v['id'];
          if($v['ids_as_sub_group'] AND $v['coa_ids']){
            
            $aIds = explode(',',$v['coa_ids']);
            $subGroup = explode('%',$v['ids_as_sub_group']);
            $coaIdsForAvailableSubCat = array();
            foreach($aIds as $aid){
              #Getting Sub Catagories
              foreach($subGroup as $z){
                $z = explode('=>',$z);
                if($aid == $z[0]){
                  $coaIdsForAvailableSubCat[] = $z[0];
                  $z[1] = str_replace(array('(',')'),array('',''),$z[1]);
                  $z[1] = explode(',',$z[1]);
                  foreach($z[1] as $gid){
                    #Check for make unique sub catagories because one group could has duplocate sub categories in varies COA 
                    if(!isset($arr[$idKey]['sub_group'][$gid])){$arr[$idKey]['sub_group'][$gid] = $groupNameAndIdById[$gid];}//End if condition
                    $arr[$idKey]['sub_group'][$gid]['coa'][] = $coaIds[$z[0]];
                  }//End foreach
                }//End if condition
              }//End foreach
            }//End foreach
            
            #Add COA of missing Sub-Categories
            foreach($aIds as $aid){if(!in_array($aid,$coaIdsForAvailableSubCat)){$arr[$idKey]['coa'][] = $coaIds[$aid];}}//End foreach
            $arr[$idKey]['sub_group'] = array_values($arr[$idKey]['sub_group']);//Reset keys




            // #Make Sub-Categories of Sub-Categories if available then mearge it
            // #And create name like 'NF2=>13%Noor Muhammad=>2' if it has sub-categories
            // $removableIndex = array();
            // foreach($arr[$idKey]['sub_group'] as $sbk => $sgv){
            //   if(isset($arr[$idKey]['sub_group'][$sbk-1]['coa'])){
            //     $com = compareMultidimensionalArray($arr[$idKey]['sub_group'][$sbk-1]['coa'],$arr[$idKey]['sub_group'][$sbk]['coa']);
            //     if($com){
            //       $name = $arr[$idKey]['sub_group'][$sbk-1]['name'].'=>'.$arr[$idKey]['sub_group'][$sbk-1]['id'].'%'.$arr[$idKey]['sub_group'][$sbk]['name'].'=>'.$arr[$idKey]['sub_group'][$sbk]['id'];
            //       $arr[$idKey]['sub_group'][$sbk-1]['name'] = $name;
            //       $arr[$idKey]['sub_group'][$sbk]['name'] = $name;
            //       $arr[$idKey]['sub_group'][$sbk-1]['mearge'] = true;
            //       $removableIndex[] = $sbk-1;
            //       //unset($arr[$idKey]['sub_group'][$sbk]);
            //     }//End if condition
            //   }//End if condition
            // }//End foreach
            // foreach($removableIndex as $v){unset($arr[$idKey]['sub_group'][$v]);}
            // //print_r($removableIndex);




            // foreach($arr[$idKey]['sub_group'] as $sbk => $sgv){
            //   if(@$sgv['mearge']){
            //     $nameArr = explode('%',$sgv['name']);
            //     $arr[$idKey]['sub_group'][$sbk]['name'] = explode('=>',$nameArr[0])[0];
            //     $coa = $arr[$idKey]['sub_group'][$sbk]['coa'];
            //     unset($arr[$idKey]['sub_group'][$sbk]['coa']);
            //     unset($nameArr[0]);
            //     foreach($nameArr as $v){
            //       $v = explode('=>',$v);
            //       $arr[$idKey]['sub_group'][$sbk]['sub_group'][] = array('id' => $v[1], 'name' => $v[0]);
            //     }
            //   }//End if condition
            // }//End foreach





          }else{
            //$arr[$idKey]['sub_group'] = array();
            if($v['coa_ids']){
              $v['coa_ids'] = explode(',',$v['coa_ids']);
              foreach($v['coa_ids'] as $h){$arr[$idKey]['coa'][] = $coaIds[$h];}//End if condition
            }//End if condition
          }//End if condition
        }//End if condition
      }//End foreach
    }//End foreach
    $responseType = 'gr_wise';
    //print_r($arr);
  }//End if condition

  $res = array('status' => true, 'type' => $responseType, 'data' => $arr);
  echo json_encode($res);

?>