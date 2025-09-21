local Sutdent={
    --成员变量声明1,内部声明
    name="张三",
    age=18,
    sex="男",

    --添加方法其一,内部声明,
    show= function(self)
        print("姓名:"..self.name.."年龄:"..self.age.."性别:"..self.sex)
    end,
    show1=function(t)
        --print(Sutdent.name+Sutdent.age+Sutdent.sex)
        print("姓名:"..t.name.."年龄:"..t.age.."性别:"..t.sex)
    end,
    show2=function()
        --print("姓名:"..Sutdent.name.."年龄:"..Sutdent.age.."性别:"..Sutdent.sex)
        --表内部方法调用 表内部变量,不能直接访问成员变量,要加上表名,以此辨别变量来自何处    (表不是local)
    end
   
}
 --成员变量声明2,外部声明
Sutdent.bj="北京"

Sutdent:show()
Sutdent.show1(Sutdent)

--添加方法其二,外部声明 
--1点号声明
--1.1 function关键字+类名.方法名  没有self参数
--1.2 表名.方法名=function()     变量形式声明
--2冒号声明
--2.1 function关键字+类名:方法名(!!!!!!!!_______冒号形式声明的方法,只能在表外部声明________!!!!!!!)  隐式self参数
--2.2 表名:方法名=function () 错误申明形式
function Sutdent.up()
    print("up 点号 无self参数")
end
function Sutdent:up2()
   print("UP2 冒号 隐式self"..self.name..self.age..self.sex)
end
Sutdent.up3=function(self)
    print("up3 点号 显示self "..self.name..self.age..self.sex)
end
Sutdent.up3_1=function (self,t)
    print("up3 点号 显示self+参数t "..self.name..self.age..self.sex..t)
end
Sutdent.up4=function(t)
    print("up4 参数 t"..t.name..t.age..t.sex)
end
-- Sutdent:up4()=function ()
--  错误申明形式    
-- end
function Sutdent:up5(t)
    print("up5 冒号 隐式self+参数t "..self.name..self.age..self.sex..t)
end

Sutdent.up()--up 点号 无self 无参数
Sutdent:up()--up 点号 无self 无参数
--_______________________________________________________
--虽然是冒号形式声明,但是可以用点号形式调用,手动传入self参数
Sutdent:up2()--up2 冒号 隐式self
Sutdent.up2(Sutdent)--up2 点号 隐式self
--______________________________________________________



--Sutdent.up3()--up3 点号 显示self,调用出错,未传入self参数
Sutdent.up3(Sutdent)--up3 点号 显示self
Sutdent.up3_1(Sutdent,"123")
--Sutdent.up3_1("123")--up3 点号 显示self+参数t 错误,参数不足
--______________________________________________________
--虽然是点号形式声明,但是可以用冒号形式调用,自动传入self参数
Sutdent:up3_1("123")--up3 点号 显示self+参数t
--______________________________________________________

Sutdent.up4(Sutdent)--up4 参数t
--Sutdent.up4()--up4 错误,未传入t参数

--Sutdent.up5()--up5 错误,未传入任何参数
Sutdent:up5("123")--up5 冒号 隐式self+参数t
--Sutdent:up5(Sutdent,"123")--up5 冒号 隐式self+参数t 冒号是默认self参数,不用传入 
Sutdent.up5(Sutdent,"456")--up5 点号 显示self+参数t
--Sutdent.up5(Sutdent)--错误,未传入t参数
--Sutdent.up5("789")--up5 点号 未传入self参数
--总结:
--1 冒号形式声明的方法,可以点号形式调用,显示传入self参数,若有其他参数,再传入其他参数
--1.1冒号形式声明的方法,冒号形式调用,无需显示传入self参数,直接传入其他参数
--2 点号形式声明的方法,点号形式调用,看参数列表传入参数,
--2.2 点号形式声明的方法,可以冒号形式调用,自动传入self参数,再看参数列表传入参数