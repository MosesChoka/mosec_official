class PagesController < ApplicationController
  def home
    @places= Place.mappable
  end

  def about
  end

  def services
  end

  def projects
  end

  def subs
  end

  def blog
  end
end
