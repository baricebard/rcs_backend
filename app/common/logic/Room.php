<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/6/25/025
 * Time: 0:21
 */

namespace app\common\logic;


class Room extends LogicBase
{

    //增加房间
    public function addRoom($user_id,$title,$envelope_amount,$pwd,$tax){

        $room = [
            'envelope_amount' => $envelope_amount,
            'room_uuid' => genUuid(),
            'title' => $title,
            'description' => '欢迎大家进入新房间',
            'pic_url' => '',
            'tax' => $tax,
            'is_voucher' => 0,
            'switch_action' => 1,
            'end_time' => 0,
            'user_id' => $user_id,
            'room_card' => $pwd,
            'total_count' => 0,
            'total_amount' => 0
        ];

        $room['id'] = $this->modelRoom->addInfo($room);

        return $room;

    }



}