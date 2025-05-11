<?php

function zoraxy_enabled()
{
    $model = new \OPNsense\Zoraxy\General();
    return (string)$model->enabled == '1';
}

function zoraxy_services()
{
    $services = array();

    if (!zoraxy_enabled()) {
        return $services;
    }

    $services[] = array(
        'description' => gettext('zoraxy'),
        'configd' => array(
            'restart' => array('zoraxy restart'),
            'start' => array('zoraxy start'),
            'stop' => array('zoraxy stop'),
        ),
        'name' => 'zoraxy',
        'pid' => '/var/run/zoraxy/zoraxy.pid'
    );

    return $services;
}
