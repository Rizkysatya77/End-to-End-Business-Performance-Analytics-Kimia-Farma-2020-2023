-- New table untuk laporan result analisyt transaksi company Kimia Farma
create or replace table `rakamin-kf-analytics-52561.kimia_farma.kf_analisa_transaksi` AS

with Basedata as(
  select 
    ft.transaction_id,
    ft.date,
    ft.branch_id,
    kc.branch_name,
    kc.kota,
    kc.provinsi,
    kc.rating as rating_cabang,
    ft.customer_name,
    ft.product_id,
    p.product_name,
    ft.price as actual_price,
    ft.discount_percentage,
    ft.rating as rating_transaksi
  from 
      `rakamin-kf-analytics-52561.kimia_farma.kf_final_transaction` as ft  
  left join 
      `rakamin-kf-analytics-52561.kimia_farma.kf_kantor_cabang` as kc 
      on ft.branch_id = kc.branch_id
  left join 
      `rakamin-kf-analytics-52561.kimia_farma.kf_product` as p 
      on ft.product_id = p.product_id
), 
  
calculation as (
  select 
    *,
    -- Menentukan persentase gross laba berdasarkan harga produk
    case
      when bd.actual_price > 500000 then 0.30
      when bd.actual_price > 300000 and bd.actual_price <= 500000 then 0.25
      when bd.actual_price > 100000 and bd.actual_price <= 300000 then 0.2
      when bd.actual_price > 50000 and bd.actual_price <= 100000 then 0.15
      else 0.10
    end as persentase_gross_laba,

    -- Menghitung nett sales setelah dikurangi discount
    round((bd.actual_price - (bd.actual_price * bd.discount_percentage)),2) as nett_sales,
    
  from 
    Basedata as bd
)

select 
    transaction_id,
    date,
    branch_id,
    branch_name,
    kota,
    provinsi,
    rating_cabang,
    customer_name,
    product_id,
    product_name,
    actual_price,
    discount_percentage,
    persentase_gross_laba,
    nett_sales,

    -- Menghitung keuntungan bersih dari penjualan sesuai tier persentase laba
    round((nett_sales * persentase_gross_laba),2) as nett_profit,

    rating_transaksi
from 
    calculation as c;
