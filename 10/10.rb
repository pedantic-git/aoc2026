#!/usr/bin/env ruby

require 'pp'
require_relative '../grid'

class Lake < Grid

  def color(v,c)
    case c
    when '@'
      {color: :green, mode: :bold}
    when 'S'
      {color: :red}
    when '#'
      {color: :cyan}
    else
      super
    end
  end

  # The score of this lake (sum of each robot's minimum distance)
  def score
    robots.sum {find_shelter(it)}
  end
  
  # Locations of all the robots
  def robots
    select {_2 == '@'}.keys
  end

  # Locations of all the shelters
  def shelters
    select {_2 == 'S'}.keys
  end

  # Find the nearest shelter for space v and return the number of steps
  # it took to get there
  def find_shelter(v)
    shelters.map {distance(v, it)}.min
  end

  # Finds a valid path distance from->to or Float::INFINITY if no path available
  def distance(from,to)
    astar(from, to) {%w[. S].include? _2}.length - 1
  rescue Grid::NoPathAvailableError
    return Float::INFINITY
  end
  
end

lakes = ARGF.readlines.chunk { /^$/ =~ it ? :_separator : true }.map(&:last)
p lakes.map {Lake.new(it).score}.reduce(:*)
