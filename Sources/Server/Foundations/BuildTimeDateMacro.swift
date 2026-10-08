import Foundation

@freestanding(expression)
public macro buildTimeDate() -> Foundation.Date = #externalMacro(
  module: "MetadataMacros",
  type: "BuildTimeDateMacro",
)
