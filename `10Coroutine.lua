--******************协同程序*******************************
--**************协程创建
--携程本质就是一个线程对象
cor=function()
--print(123)
end

co=coroutine.create(cor)--创建一个协程，返回线程
print(cor)
co2=coroutine.wrap(cor)--创建一个协程,返回函数
--**************协程运行
coroutine.resume(co)--通过create创建的协程，调用resume方法，启动协程
co2();--通过wrap创建的协程，调用函数，启动协程
--**************协程挂起
fun2=function()
    local i=0
    while true do
        print(i)
        i=i+1
        coroutine.yield(i)
    end
end
co3=coroutine.create(fun2)
bool,i=coroutine.resume(co3)--协程挂起，返回两个值，第一个值表示协程是否挂起，第二个值表示协程返回的值
print(bool,i)
co4=coroutine.wrap(fun2)
co4()
--**************协程状态
print(coroutine.status(co3))--获取协程状态,状态为dead表示协程已经结束,suspended表示协程挂起,running表示正在运行(running只在协程中才有用)
id=coroutine.running()--获取当前正在运行的协程号