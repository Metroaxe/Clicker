love = require("love")

function love.update(dt)
local mx, my = love.mouse.getPosition()
end

function love.load()
circle = {x = 390, y = 300, h = 50, w = 50}
r = circle.w
score = 0
end

function love.mousereleased( x, y, button, istouch, presses)
    if button == 1 then
        if Collision(circle.x, x, circle.y, y, r) then
            score = score + 1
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
function love.draw()
    love.graphics.print("Clicks :"..tostring(score), 360, 50)
    love.graphics.setColor(150/255,250/255,10/255)
    love.graphics.circle("fill", circle.x, circle.y, circle.h, circle.w)
end