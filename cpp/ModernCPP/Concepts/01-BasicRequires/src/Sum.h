#pragma once

template<typename T>
concept Summable = requires(T a, T b) 
{
	{ a + b } -> std::same_as<T>;
};

template<typename T>
	requires Summable<T>
T Sum(T a, T b)
{
	return a + b;
}

