love = require("love")

function love.update(dt)
local mx, my = love.mouse.getPosition()
score = score + sps * dt
end
function love.load()
circle = {x = 390, y = 300, h = 50, w = 50}
uis = {{x = 600, y = 200, h = 20, w = 160, price = 20, text = "ts is +uno", value = 1, scaling = 10/100},
        {x = 600, y = 250, h = 20, w = 160, price = 50, text = "ts is +dos", value = 2, scaling = 20/100},
        {x = 600, y = 300, h = 20, w = 160, price = 80, text = "ts is +tre", value = 3, scaling = 40/100},
        {x = 600, y = 350, h = 20, w = 160, price = 120, text = "ts is +quatro", value = 4, scaling = 60/100},
        {x = 600, y = 400, h = 20, w = 160, price = 150, text = "ts is +sinko", value = 5, scaling = 80/100}
}
upgrades = {{text = "sps +10%", price = 100, x = 0, y = 200, h = 20, w = 160, value = 10/100, typ = "sps", scaling = 20/100},
            {text = "sps +20%", price = 300, x = 0, y = 250, h = 20, w = 160, value = 20/100, typ = "sps", scaling = 50/100},
            {text = "clicks +10%", price = 50, x = 0, y = 300, h = 20, w = 160, value = 10/100, typ = "clicks", scaling = 20/100},
            {text = "clicks +20%", price = 200, x = 0, y = 350, h = 20, w = 160, value = 20/100, typ  = "clicks", scaling = 50/100},
}
r = circle.w
score = 0
sps = 0
clicks = 1
end
function love.mousereleased( x, y, button, istouch, presses)
    if button == 1 then
        if Collision(circle.x, x, circle.y, y, r) then
            score = score + clicks
        end
        for i = 1, #uis do
            if CollisionR({x = x, y = y, h = 10, w = 10},uis[i]) and score >= uis[i].price then
                sps = sps + uis[i].value
                score = score - uis[i].price
                uis[i].price = uis[i].price + uis[i].price * uis[i].scaling
                
            end
        end
        for i = 1, #upgrades do
            if CollisionR({x = x, y = y, h = 10, w = 10},upgrades[i]) and score >= upgrades[i].price then
                if upgrades[i].typ == "sps" then
                    sps = sps + sps * upgrades[i].value
                    score = score - upgrades[i].price
                    upgrades[i].price = upgrades[i].price + upgrades[i].price * upgrades[i].scaling
                end
                if upgrades[i].typ == "clicks" then
                    clicks = clicks + clicks * upgrades[i].value
                    score = score - upgrades[i].price
                    upgrades[i].price = upgrades[i].price + upgrades[i].price * upgrades[i].scaling
                end
            end
        end
    end
end
function Distance(x1, x2, y1, y2)
    return ((x2 - x1)^2 + (y2 - y1)^2)^(1/2)
end

function Collision(x1, x2, y1, y2, r)
    distance = Distance(x1, x2, y1, y2)
    if distance <= r then
        return true
    else
        return false
    end
end

function CollisionR(a, b)
    if a.x < b.x + b.w and a.x + a.w > b.x and a.y < b.y + b.h and a.y + a.h > b.y then
        return true

    end
    return false
end

function love.draw()
    love.graphics.setColor(150/255,250/255,10/255)
    love.graphics.circle("fill", circle.x, circle.y, circle.h, circle.w)
    for i = 1, #uis do
        love.graphics.setColor(150/255,250/255,10/255)
        love.graphics.rectangle("fill", uis[i].x, uis[i].y, uis[i].w, uis[i].h)    
        love.graphics.setColor(100/255,1/255,250/255)
        love.graphics.print(uis[i].text.." , ".."price :"..tostring(uis[i].price), uis[i].x, uis[i].y)
    end
    for i = 1, #upgrades do
        love.graphics.setColor(150/255,250/255,10/255)
        love.graphics.rectangle("fill", upgrades[i].x, upgrades[i].y, upgrades[i].w, upgrades[i].h)    
        love.graphics.setColor(100/255,1/255,250/255)
        love.graphics.print(upgrades[i].text.." : ".."price :"..upgrades[i].price, upgrades[i].x,  upgrades[i].y)
    end
    love.graphics.setColor(100/255,1/255,250/255)
    love.graphics.print("Clicks :"..tostring(math.floor(score)), 360, 50)
end