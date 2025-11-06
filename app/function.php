<?php

use think\Db;

function saveTargetPic($target_name,$pic,$id,$field){

    list($type, $data) = explode(';', $pic);
    list(, $data)      = explode(',', $data);
    list(,$ext_name) = explode('/',$type);

    $data = base64_decode($data);

    $targetM = Db::name($target_name);

    $target = $targetM->where('id','=',$id)->find();

    if(empty($target)){
        return ['code'=>'999087','msg'=>'找不到資料表'];
    }

    if( ! array_key_exists($field,$target)){
        return ['code'=>'999087','msg'=>'欄位錯誤'];
    }

    //站內路徑
    $path = "upload/{$target_name}";
    if(!file_exists($path)){
        mkdir($path, 0777, true);
    }

    $now_ts = time();

    $file_name = "{$target['id']}_{$field}_{$now_ts}.{$ext_name}";

    //真實路徑
    $pic_path = ROOT_PATH."public/{$path}/{$file_name}";

    file_put_contents($pic_path, $data);


    //網路絕對路徑
    //$target[$field] = "http://{$domain}/{$path}/{$file_name}";
    $target[$field] = "/{$path}/{$file_name}";

    //dump($target);
    //dump($id_field);
    //dump($id);
    $targetM->where('id','=',$id)->update($target);
    //Db::name($target_name)->where($id_field,'=',$id)->update($target);
    //dump($targetM);

    return ['code'=>'0','msg'=>'savePic','data'=>$target];
}