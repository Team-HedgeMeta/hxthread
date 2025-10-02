package hxthread;

import sys.thread.Mutex;
import sys.thread.FixedThreadPool;
import openfl.utils.Assets;

class HxThread
{
    public static var pool:FixedThreadPool;
    public static var mutex:Mutex;

    public static dynamic function threadSupported():Bool{}
    public static dynamic function loadAssetDynamic():Bool{}

    public static dynamic function progressCallback(progress:Int, length:Int):Void{}
    public static dynamic function loadFinishCallback():Void{}

    public static function load(ids:Array<String>):Array<Dynamic>
    {
        progressCallback = function(p, l){}
        loadFinishCallback = function(){}

        var result:Array<Dynamic> = [];

        var threadCount:Int = 1;

        if (threadSupported())
            threadCount = Std.int(Math.max(1, ThreadUtil.getThreadCount() - 1));

        pool = new FixedThreadPool(threadCount);
        mutex = new Mutex();

        for (id in ids)
        {
            pool.run(() -> {
                if (!loadAssetDynamic(id))
                {
                    if (Assets.exists(id, TEXT))
                        result.push(Assets.getText(id, TEXT));
                }

                progressCallback(ids.indexOf(id), ids.length - 1);
            });
        }

        return result;
    }

    public static function kill():Void
    {
        threadPool.shutdown();
        threadPool = null;
        mutex.release();
        mutex = null;
    }
}