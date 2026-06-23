<?php
class AdminerAutoLogin {
    function credentials() {
        return array('db', 'root', 'root');
    }
    function database() {
        return 'l2jmobiusinterlude';
    }
}
return new AdminerAutoLogin();
