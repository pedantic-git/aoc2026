#!/usr/bin/env ruby

require_relative '../grid'

class Mainboard < Grid
  PRETTY = {'|' => '│', '-' => '─', 'F' => '┌', '7' => '┐', 'L' => '└', 'J' => '┘', '#' => '☒', '.' => '·'}

  BLOCK = [nil, '#'].to_set.freeze
  NORTH = '.|F7'.chars.to_set.freeze
  EAST  = '.-7J'.chars.to_set.freeze
  SOUTH = '.|LJ'.chars.to_set.freeze
  WEST  = '.-FL'.chars.to_set.freeze

  def run!
    loop { break if pass!.zero? }
  end

  # Iterate over the whole grid, filling what we can and returning how many
  # cells we changed
  def pass!
    count {|coords,c| fill!(Vector[*coords]) if c == '.'}
  end

  # If the character at v can only be one thing, replace it with that thing
  def fill!(v, debug=false)
    p directions.values.map { at(v, it) } if debug
    case directions.values.map { at(v, it) }
    in [:con, :blk|:mys, :con, :blk|:mys]
      '|'
    in [:con, :blk, :blk|:mys, :blk]
      '|'
    in [:blk|:mys, :blk, :con, :blk]
      '|'
    in [:blk|:mys, :con, :blk|:mys, :con]
      '-'
    in [:blk, :con, :blk, :blk|:mys]
      '-'
    in [:blk, :blk|:mys, :blk, :con]
      '-'
    in [:blk|:mys, :con, :con, :blk|:mys]
      'F'
    in [:blk, :con|:mys, :con|:mys, :blk]
      'F'
    in [:blk|:mys, :blk|:mys, :con, :con]
      '7'
    in [:blk, :blk, :con|:mys, :con|:mys]
      '7'
    in [:con, :con, :blk|:mys, :blk|:mys]
      'L'
    in [:con|:mys, :con|:mys, :blk, :blk]
      'L'
    in [:con, :blk|:mys, :blk|:mys, :con]
      'J'
    in [:con|:mys, :blk, :blk, :con|:mys]
      'J'
    else
      nil
    end => found
    found&.tap {self[v] = found}
  end

  # Given a vector and a move, determines if the vector at the move is 
  # connectable in that direction - returns one of three values:
  # :con - a known connection
  # :blk - a blockage
  # :mys - a damaged trace
  OPEN_NORTH = '|F7'.chars.to_set.freeze
  OPEN_EAST = '-7J'.chars.to_set.freeze
  OPEN_SOUTH = '|LJ'.chars.to_set.freeze
  OPEN_WEST = '-FL'.chars.to_set.freeze
  def at(v, m)
    return :mys if self[v+m] == '.'
    case m
    when directions[:north]
      OPEN_NORTH.include? self[v+m]
    when directions[:east]
      OPEN_EAST.include? self[v+m]
    when directions[:south]
      OPEN_SOUTH.include? self[v+m]
    when directions[:west]
      OPEN_WEST.include? self[v+m]
    end ? :con : :blk
  end

  def render(c,_,_)
    PRETTY[c].colorize(color(_,c))
  end

  def color(_,c)
    case c
    when '#'
      {color: :red, mode: :bold}
    when '|', '-', 'F', '7', 'L', 'J'
      {color: :green, mode: :bold}
    else
      super
    end
  end
  
end

m = Mainboard.new(ARGF)
m.run!
puts m.fill!(Vector[0,1], true)
puts m
