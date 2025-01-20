# NPI Registry Search

NPI Registry Search is a handy tool to search for various providers based on their NPI (National Provider Identifier )

Uses simple UI and a tabular format to gracefully show the details of providers 

## Dependencies
```
  Ruby 3.3.6
  Rails 8
  Bundler
```

## Install dependencies

Install the dependencies using [Homebrew](https://brew.sh/).

Mac: You can install homebrew by using the install script at: https://brew.sh/

Linux: You can install homebrew by using the install script at: http://linuxbrew.sh/

**Bundler**

`$ gem install bundler`


## App Setup

**Unzip File**

Navigate `$ cd/npi_registry_search`

**Install required gems**

`$ bundle install`

**Create the database**

`bundle exec rake db:setup`

**Run the Migrations**

`$ rails db:migrate` 

**Seed the Data**

`$ rails db:seed`

**Start up the web server**

`$ bin/rails server`

## Testing

Run the ruby test suite:

`$ bundle exec rspec`

