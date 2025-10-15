require 'rails_helper'

RSpec.describe '投稿のテスト', type: :system do
  let!(:list) { create(:list) }
  describe 'トップ画面(root_path)のテスト' do
    before do 
      visit root_path
    end

    context '表示の確認' do
      it 'トップ画面(top_path)に「ここはTopページです」が表示されているか' do
        expect(page).to　have_content('ここはTopページです')
      end

      it 'top_pathが"/top"であるか' do
        expect(current_path).to eq('/top')
      end
    end
  end
end