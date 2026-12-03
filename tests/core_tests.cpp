#include <gtest/gtest.h>

#include <string>

TEST(TestInfrastructure, GoogleTestRunsSuccessfully)
{
    const std::string project_name{"Selah"};
    EXPECT_EQ(project_name, "Selah");
}
