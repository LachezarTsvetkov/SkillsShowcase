workspace "SkillsShowcase"
	location "build"
	architecture "x64"

	configurations
	{
		"Debug",
		"Development",
		"Release"
	}

	language "C++"
	cppdialect "C++23"
	staticruntime "On"

	-- Conformance mode (/permissive-) makes MSVC follow the standard strictly and enables two-phase name lookup,
	-- so template bodies are checked when they are defined, not only when instantiated.
	conformancemode "On"
	buildoptions { "/utf-8" }

	targetdir ("%{wks.location}/bin/%{cfg.buildcfg}-%{cfg.architecture}/%{prj.name}")
	objdir ("%{wks.location}/bin-int/%{cfg.buildcfg}-%{cfg.architecture}/%{prj.name}")

	filter "system:windows"
		systemversion "latest"

	filter "configurations:Debug"
		symbols "On"

	filter "configurations:Development"
		symbols "On"
		optimize "Speed"

	filter "configurations:Release"
		symbols "On"
		optimize "Speed"

	filter {}

local googletestDir = "vendor/googletest/googletest"

group "Dependencies"

project "GoogleTest"
	location "build/%{prj.name}"
	kind "StaticLib"

	files
	{
		googletestDir .. "/src/gtest-all.cc",
		googletestDir .. "/src/gtest_main.cc"
	}

	includedirs
	{
		googletestDir .. "/include",
		googletestDir
	}

group ""

-- Automatically discover exercises: Every folder that contains both a src/ and a tests/ folder is an exercise
-- and becomes its own test project. Adding an exercise only means creating its folder and re-running
-- Generateprojects.bat. Each exercise builds separately, so an unfinished one never blocks the others.
local function isExercise(dir)
	if dir:find("^vendor/") or dir:find("^build/") or dir:find("^Projects/") then
		return false
	end
	return os.isdir(dir .. "/src") and os.isdir(dir .. "/tests")
end

local exercises = {}
for _, dir in ipairs(os.matchdirs("**")) do
	if isExercise(dir) then
		table.insert(exercises, dir)
	end
end
table.sort(exercises)

for _, dir in ipairs(exercises) do
	group (path.getdirectory(dir))

	local projectName = dir:gsub("/", ".")

	project (projectName)
		location ("build/" .. dir)
		kind "ConsoleApp"

		files
		{
			dir .. "/src/**.h",
			dir .. "/src/**.hpp",
			dir .. "/src/**.cpp",
			dir .. "/tests/**.h",
			dir .. "/tests/**.hpp",
			dir .. "/tests/**.cpp",
			dir .. "/*.md"
		}

		includedirs
		{
			dir .. "/src",
			googletestDir .. "/include"
		}

		links { "GoogleTest" }
end

group ""
