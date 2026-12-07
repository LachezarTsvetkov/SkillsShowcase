#include <gtest/gtest.h>

#include <string>

#include "Sum.h"

struct BasicStruct
{
	int a;
	int b;
	BasicStruct(int m_a, int m_b) : a(m_a), b(m_b) {}
};

struct AdvancedStruct: public BasicStruct
{
	AdvancedStruct(int m_a, int m_b) : BasicStruct(m_a, m_b) {}

	AdvancedStruct operator+(const AdvancedStruct& other) const
	{
		return AdvancedStruct(a + other.a, b + other.b);
	}
};

struct VoidStruct : public BasicStruct
{
	VoidStruct(int m_a, int m_b) : BasicStruct(m_a, m_b) {}

	void operator+(const VoidStruct& other) const
	{
		return;
	}
};

template<typename T>
concept CanCompileSum = requires(T a, T b)
{
	Sum(a, b);
};


TEST(BasicRequires, ConceptTwoIntegers)
{
	EXPECT_EQ(Summable<int>, true);
}

TEST(BasicRequires, ConceptTwoDoubles)
{
	EXPECT_EQ(Summable<double>, true);
}

TEST(BasicRequires, ConceptTwoStrings)
{
	EXPECT_EQ(Summable<std::string>, true);
}

TEST(BasicRequires, ConceptTwoStructsNoSum)
{
	EXPECT_FALSE(Summable<BasicStruct>);
}

TEST(BasicRequires, ConceptTwoStructsWithSum)
{
	EXPECT_TRUE(Summable<AdvancedStruct>);
}

TEST(BasicRequires, SumTwoIntegers)
{
	EXPECT_EQ(Sum(1, 2), 3);
}

TEST(BasicRequires, SumTwoVoids)
{
	EXPECT_FALSE(CanCompileSum<VoidStruct>);
}
