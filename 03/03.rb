#!/usr/bin/env ruby

require_relative '../grid'

class Square < Struct.new(:nw, :width)

  def ne = Vector[nw[0], nw[1]+width]
  def se = Vector[nw[0]+width, nw[1]+width]
  def sw = Vector[nw[0]+width, nw[1]]

  def vertices = [nw, ne, se, sw]

end

class Forest < Grid

  # Given a vector, list all the possible squares with that vector as the
  # nw corner (will go out of bounds to the south - cheaper than checking)
  def possible_squares_from(v)
    1.upto(width-v[1]-1).map {|w| Square.new(v,w)}
  end

  # Count the number of actual squares with v as the nw corner
  def squares_at(v)
    return 0 if self[v] != '#'
    possible_squares_from(v).count {|s| s.vertices.all? {|v| self[v] == '#'}}
  end

  # Count the total number of squares in the grid
  def squares
    sum {|v,_| squares_at(v)}
  end

end

f = Forest.new(ARGF)
p f.squares

