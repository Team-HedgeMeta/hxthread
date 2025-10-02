package hxthread;

import sys.thread.FixedThreadPool;

@:headerCode('
#include <iostream>
#include <thread>
')
class ThreadUtil
{
    @:functionCode('
		return std::thread::hardware_concurrency();
    ')
	@:noCompletion
    public static inline function getThreadCount():Int
    {
        return -1;
    }
}