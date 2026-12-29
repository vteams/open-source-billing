require 'date'
require_relative '../../app/helpers/projects_helper'

RSpec.describe 'Project task date grouping' do
  include ProjectsHelper

  let(:params) { { group: 'week' } }

  def group_key(date)
    date.strftime(project_task_date_format)
  end

  it 'renders the first days of January before the first Monday' do
    expect(month_date_range(group_key(Date.new(2025, 1, 1)))).to eq('(30 Dec 2024 -  5 Jan 2025)')
  end

  it 'keeps Monday through Sunday together across New Year' do
    monday = Date.new(2024, 12, 30)
    expect(group_key(monday)).to eq(group_key(monday + 6))
    expect(group_key(monday)).not_to eq(group_key(monday + 7))
  end

  it 'handles a week belonging to the previous ISO year' do
    expect(month_date_range(group_key(Date.new(2021, 1, 1)))).to eq('(28 Dec 2020 -  3 Jan 2021)')
  end

  it 'preserves the range for a mid-year week' do
    expect(month_date_range(group_key(Date.new(2025, 6, 18)))).to eq('(16 Jun 2025 - 22 Jun 2025)')
  end

  it 'preserves daily and monthly labels' do
    date = Date.new(2025, 1, 1)
    params[:group] = 'day'
    expect(group_key(date)).to eq('Wednesday 01-Jan 2025')
    params[:group] = 'month'
    expect(group_key(date)).to eq('January 2025')
  end
end
