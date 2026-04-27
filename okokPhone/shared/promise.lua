-- Minimal Promise implementation for FiveM Lua
-- Source: https://github.com/citizenfx/cfx-server-data/blob/master/resources/%5Bsystem%5D/promises/client.lua

local Promise = {}
Promise.__index = Promise

function Promise.new(executor)
    local self = setmetatable({}, Promise)
    self.status = 'pending'
    self.value = nil
    self.reason = nil
    self._fulfilled = nil
    self._rejected = nil
    local function resolve(value)
        if self.status == 'pending' then
            self.status = 'fulfilled'
            self.value = value
            if self._fulfilled then self._fulfilled(value) end
        end
    end
    local function reject(reason)
        if self.status == 'pending' then
            self.status = 'rejected'
            self.reason = reason
            if self._rejected then self._rejected(reason) end
        end
    end
    executor(resolve, reject)
    return self
end

function Promise:next(onFulfilled, onRejected)
    self._fulfilled = onFulfilled
    self._rejected = onRejected
    if self.status == 'fulfilled' and onFulfilled then
        onFulfilled(self.value)
    elseif self.status == 'rejected' and onRejected then
        onRejected(self.reason)
    end
    return self
end

function Promise.resolve(value)
    return Promise.new(function(resolve, _)
        resolve(value)
    end)
end

function Promise.reject(reason)
    return Promise.new(function(_, reject)
        reject(reason)
    end)
end

return Promise
