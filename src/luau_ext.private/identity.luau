local function identity<T>(x: T): T
	return x
end

export type Identity<T> = (x: T) -> T

return identity
