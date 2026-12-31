#!/usr/bin/env python3
"""Saves, cheats, novo cheat e fechar jogo no visual do prototipo.
Uso: cd ~/MY-BOY && python menus_restantes.py"""
import os, sys
import xml.dom.minidom

D = "APKTOOL/res/layout/"
if not os.path.isdir(D):
    sys.exit("ERRO: rode dentro da pasta MY-BOY")

NS = 'xmlns:android="http://schemas.android.com/apk/res/android"'
APP = 'xmlns:app="http://schemas.android.com/apk/res-auto"'
W = 'android:layout_width="wrap_content" android:layout_height="wrap_content"'
F = {}

F["save_slot_item.xml"] = f'''<LinearLayout {NS} android:orientation="vertical"
    android:paddingLeft="12dp" android:paddingRight="12dp" android:paddingTop="5dp" android:paddingBottom="5dp"
    android:layout_width="match_parent" android:layout_height="wrap_content">
  <LinearLayout android:orientation="horizontal" android:gravity="center_vertical" android:padding="10dp"
      android:background="@drawable/mb_pref_bg_off" android:layout_width="match_parent" android:layout_height="wrap_content">
    <ImageView android:id="@id/screenshot" android:layout_width="96dp" android:layout_height="72dp"
        android:layout_marginRight="12dp" android:scaleType="fitCenter"/>
    <LinearLayout android:orientation="vertical" android:layout_width="0dp" android:layout_weight="1" android:layout_height="wrap_content">
      <TextView android:id="@id/name" android:textSize="15sp" android:textStyle="bold" android:textColor="#fff3f1fb"
          android:singleLine="true" android:ellipsize="end" android:layout_width="match_parent" android:layout_height="wrap_content"/>
      <TextView android:id="@id/date" android:textSize="12sp" android:textColor="#ffa29ec2" {W}/>
      <TextView android:id="@id/time" android:textSize="12sp" android:textColor="#ff8d78f5" {W}/>
    </LinearLayout>
  </LinearLayout>
</LinearLayout>'''

F["cheats.xml"] = f'''<androidx.constraintlayout.widget.ConstraintLayout {NS} {APP} android:id="@id/content"
    android:background="#ff0d0c15" android:layout_width="match_parent" android:layout_height="match_parent">
  <TextView android:id="@+id/mb_cheat_title" android:text="Cheats" android:textSize="21sp" android:textStyle="bold"
      android:textColor="#fff3f1fb" android:padding="20dp" android:layout_width="0dp" android:layout_height="wrap_content"
      app:layout_constraintTop_toTopOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintEnd_toEndOf="parent"/>
  <ListView android:id="@id/cheat_list" android:divider="#14ffffff" android:dividerHeight="1dp"
      android:layout_width="0dp" android:layout_height="0dp" app:layout_constraintTop_toBottomOf="@id/mb_cheat_title"
      app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintStart_toStartOf="parent" app:layout_constraintEnd_toEndOf="parent"/>
  <com.google.android.material.floatingactionbutton.FloatingActionButton android:id="@id/new_cheat" {W}
      android:clickable="true" android:layout_marginBottom="16dp" android:layout_marginEnd="16dp"
      app:srcCompat="@drawable/ic_baseline_add_24" app:backgroundTint="#ff8d78f5" app:tint="#ffffffff"
      app:layout_constraintBottom_toBottomOf="parent" app:layout_constraintEnd_toEndOf="parent"/>
  <com.google.android.material.floatingactionbutton.FloatingActionButton android:id="@+id/mb_lib_fab" {W}
      android:clickable="true" android:layout_marginBottom="12dp" android:layout_marginEnd="16dp"
      android:src="@android:drawable/ic_menu_search" android:onClick="mbLib" app:fabSize="mini"
      app:backgroundTint="#ff292840" app:tint="#fff3f1fb"
      app:layout_constraintBottom_toTopOf="@id/new_cheat" app:layout_constraintEnd_toEndOf="parent"/>
</androidx.constraintlayout.widget.ConstraintLayout>'''

F["new_cheat.xml"] = f'''<androidx.fragment.app.FragmentContainerView {NS}
    android:name="com.fastemulator.gba.EditCheatActivity$CheatFragment" android:id="@id/main"
    android:background="#ff0d0c15" android:layout_width="match_parent" android:layout_height="match_parent"/>'''

F["close_rom_dialog.xml"] = f'''<LinearLayout {NS} android:orientation="vertical" android:padding="16dp"
    android:background="#ff15141f" android:layout_width="match_parent" android:layout_height="wrap_content">
  <TextView android:text="@string/confirm_close" android:textSize="15sp" android:textColor="#fff3f1fb"
      android:layout_marginBottom="14dp" android:layout_width="match_parent" android:layout_height="wrap_content"/>
  <CheckBox android:id="@id/confirm_on_close" android:checked="true" android:text="@string/confirm_on_close"
      android:textColor="#ffa29ec2" android:buttonTint="#ff8d78f5"
      android:layout_width="match_parent" android:layout_height="wrap_content"/>
</LinearLayout>'''

head = '<?xml version="1.0" encoding="utf-8"?>\n'
for nome, xml_ in F.items():
    xml.dom.minidom.parseString((head + xml_).encode())
for nome, xml_ in F.items():
    open(D + nome, "w", encoding="utf-8").write(head + xml_ + "\n")
print("OK:", len(F), "menus atualizados")
