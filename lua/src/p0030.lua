-- Project Euler Problem 30
--
-- It was easy to adapt this from p34
--
-- Problem:
--
-- Surprisingly there are only three numbers that can be written as the sum of
-- fourth powers of their digits:
--
--     1634 = 1**4 + 6**4 + 3**4 + 4**4
--     8208 = 8**4 + 2**4 + 0**4 + 8**4
--     9474 = 9**4 + 4**4 + 7**4 + 4**4
--
-- As 1 = 1**4 is not a sum it is not included.
--
-- The sum of these numbers is 1634 + 8208 + 9474 = 19316.
--
-- Find the sum of all the numbers that can be written as the sum of fifth powers
-- of their digits.

return {
    solution = function()
        local answer = 0

        for i = 2,1000000 do
            local is = tostring(i)
            local sum = 0
            for idx = 1,#is do
                local digit = tonumber(is:sub(idx, idx))
                sum = sum + digit * digit * digit * digit * digit
            end
            if sum == i then
                answer = answer + i
            end
        end

        return answer
    end
}
