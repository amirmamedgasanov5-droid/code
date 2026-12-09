package app.sakina.reader.adapters;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Resources;
import android.os.Handler;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.snackbar.Snackbar;
import app.sakina.reader.notifications.AlarmScheduler;
import app.sakina.reader.R;
import app.sakina.reader.screens.MiniBoxFragment;
import app.sakina.reader.screens.AzkarUserContentActivity;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.UtilsTime;
import app.sakina.reader.storage.UserDuaDb;
import app.sakina.reader.dialogs.DialogDuaAddingOne;
import app.sakina.reader.contracts.ItemDua;
import app.sakina.reader.models.ModelDua;
import app.sakina.reader.models.ModelDuaSeparator;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

public class AzkarAddDuaAdapter extends RecyclerView.Adapter<RecyclerView.ViewHolder> {
    private static final int TYPE_DUA = 0;
    private static final int TYPE_SEPARATOR = 1;
    public boolean containsSeparatorFuture;
    public boolean containsSeparatorOverdue;
    public boolean containsSeparatorToday;
    public boolean containsSeparatorTomorrow;
    Context ctx;
    public UserDuaDb db_add_dua;
    List<ItemDua> items = new ArrayList();

    public AzkarAddDuaAdapter(Context context) {
        this.ctx = context;
        this.db_add_dua = new UserDuaDb(this.ctx);
        addDuasFromDB();
    }

    @Override
    public RecyclerView.ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        if (i == 0) {
            View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.reminder_model_task, viewGroup, false);
            return new DuaViewHolder(inflate, (TextView) inflate.findViewById(R.id.tvTaskTitle), (TextView) inflate.findViewById(R.id.tvTaskDate), (ImageView) inflate.findViewById(R.id.cvTaskPriority));
        }
        if (i != 1) {
            return null;
        }
        View inflate2 = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.reminder_separator, viewGroup, false);
        return new SeparatorViewHolder(inflate2, (TextView) inflate2.findViewById(R.id.tvSeparatorName));
    }

    @Override
    public void onBindViewHolder(RecyclerView.ViewHolder viewHolder, int i) {
        ItemDua itemDua = this.items.get(i);
        Resources resources = viewHolder.itemView.getResources();
        if (itemDua.isDua()) {
            viewHolder.itemView.setEnabled(true);
            final ModelDua modelDua = (ModelDua) itemDua;
            final DuaViewHolder duaViewHolder = (DuaViewHolder) viewHolder;
            View view = duaViewHolder.itemView;
            duaViewHolder.title.setText(modelDua.getTitle());
            if (modelDua.getDate() != 0) {
                duaViewHolder.date.setText(UtilsTime.getFullDate(modelDua.getDate()));
            } else {
                duaViewHolder.date.setText((CharSequence) null);
            }
            view.setVisibility(0);
            duaViewHolder.priority.setEnabled(true);
            if (modelDua.getDate() != 0 && modelDua.getDate() < Calendar.getInstance().getTimeInMillis()) {
                view.setBackgroundColor(resources.getColor(R.color.gray_200));
            } else {
                view.setBackgroundColor(resources.getColor(R.color.gray_50));
            }
            duaViewHolder.title.setTextColor(resources.getColor(R.color.primary_text_default_material_light));
            duaViewHolder.date.setTextColor(resources.getColor(R.color.secondary_text_default_material_light));
            duaViewHolder.priority.setColorFilter(resources.getColor(modelDua.getPriorityColor()));
            duaViewHolder.priority.setImageResource(R.drawable.ic_checkbox_blank_circle_white_48dp);
            view.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View view2) {
                    AzkarAddDuaAdapter.openAzkarMoreAct(AzkarAddDuaAdapter.this.ctx, duaViewHolder.getLayoutPosition());
                }
            });
            view.setOnLongClickListener(new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View view2) {
                    new Handler().postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            AzkarAddDuaAdapter.this.removeDuaDialog(duaViewHolder.getLayoutPosition());
                        }
                    }, 700L);
                    return true;
                }
            });
            duaViewHolder.priority.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View view2) {
                    AzkarAddDuaAdapter.this.showDuaEditDialog(modelDua);
                }
            });
            return;
        }
        ((SeparatorViewHolder) viewHolder).type.setText(resources.getString(((ModelDuaSeparator) itemDua).getType()));
    }

    public static void openAzkarMoreAct(Context context, int i) {
        Intent intent = new Intent();
        intent.setClass(context, AzkarUserContentActivity.class);
        intent.putExtra("page", i);
        context.startActivity(intent);
    }

    public static void openAzkarMoreMiniList(Context context) {
        Intent intent = new Intent();
        intent.setClass(context, MiniBoxFragment.class);
        intent.putExtra(MiniBoxFragment.CONTENT_VERSION, AzkarUserContentActivity.PREF_ADD_DUA);
        context.startActivity(intent);
    }

    @Override
    public int getItemViewType(int i) {
        return getItem(i).isDua() ? 0 : 1;
    }

    public void removeDuaDialog(final int i) {
        AlertDialog.Builder builder = new AlertDialog.Builder(this.ctx);
        builder.setMessage(R.string.dialog_removing_message);
        ItemDua item = getItem(i);
        if (item.isDua()) {
            final long timeStamp = ((ModelDua) item).getTimeStamp();
            final boolean[] zArr = {false};
            builder.setPositiveButton(R.string.dialog_ok, new DialogInterface.OnClickListener() {
                @Override
                public void onClick(DialogInterface dialogInterface, int i2) {
                    AzkarAddDuaAdapter.this.removeItem(i);
                    zArr[0] = true;
                    Snackbar make = Snackbar.make(((Activity) AzkarAddDuaAdapter.this.ctx).findViewById(R.id.coordinator), R.string.dialog_removed, 0);
                    make.setAction(R.string.dialog_cancel, new View.OnClickListener() {
                        @Override
                        public void onClick(View view) {
                            AzkarAddDuaAdapter.this.addDua(AzkarAddDuaAdapter.this.db_add_dua.query().getDua(timeStamp), false);
                            zArr[0] = false;
                        }
                    });
                    make.getView().addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                        @Override
                        public void onViewAttachedToWindow(View view) {
                        }

                        @Override
                        public void onViewDetachedFromWindow(View view) {
                            if (zArr[0]) {
                                AlarmScheduler.removeAlarmTaskReminder(AzkarAddDuaAdapter.this.ctx, timeStamp);
                                AzkarAddDuaAdapter.this.db_add_dua.removeDua(timeStamp);
                            }
                        }
                    });
                    make.show();
                    dialogInterface.dismiss();
                }
            });
            builder.setNegativeButton(R.string.dialog_cancel, new DialogInterface.OnClickListener() {
                @Override
                public void onClick(DialogInterface dialogInterface, int i2) {
                    dialogInterface.cancel();
                }
            });
        }
        builder.show();
    }

    public void showDuaEditDialog(ModelDua modelDua) {
        DialogDuaAddingOne.newInstance(modelDua).show(((AppCompatActivity) this.ctx).getSupportFragmentManager(), "DialogDuaAddingOne");
    }

    /** Добавляет дуа в список в порядке даты; при необходимости вставляет заголовок раздела. */
    public void addDua(ModelDua modelDua, boolean z) {
        int i = -1;
        ModelDuaSeparator modelDuaSeparator = null;
        for (int i2 = 0; i2 < getItemCount(); i2++) {
            if (getItem(i2).isDua() && modelDua.getDate() < ((ModelDua) getItem(i2)).getDate()) {
                i = i2;
                break;
            }
        }
        if (modelDua.getDate() != 0) {
            Calendar calendar = Calendar.getInstance();
            calendar.setTimeInMillis(modelDua.getDate());
            Calendar calendar2 = Calendar.getInstance();
            int i3 = (calendar.get(1) * 1000) + calendar.get(6);
            int i4 = (calendar2.get(1) * 1000) + calendar2.get(6);
            if (i3 < i4) {
                modelDua.setDateStatus(ModelDuaSeparator.TYPE_OVERDUE);
                if (!this.containsSeparatorOverdue) {
                    this.containsSeparatorOverdue = true;
                    modelDuaSeparator = new ModelDuaSeparator(ModelDuaSeparator.TYPE_OVERDUE);
                }
            } else if (i3 == i4) {
                modelDua.setDateStatus(ModelDuaSeparator.TYPE_TODAY);
                if (!this.containsSeparatorToday) {
                    this.containsSeparatorToday = true;
                    modelDuaSeparator = new ModelDuaSeparator(ModelDuaSeparator.TYPE_TODAY);
                }
            } else if (i3 == i4 + 1) {
                modelDua.setDateStatus(ModelDuaSeparator.TYPE_TOMORROW);
                if (!this.containsSeparatorTomorrow) {
                    this.containsSeparatorTomorrow = true;
                    modelDuaSeparator = new ModelDuaSeparator(ModelDuaSeparator.TYPE_TOMORROW);
                }
            } else {
                modelDua.setDateStatus(ModelDuaSeparator.TYPE_FUTURE);
                if (!this.containsSeparatorFuture) {
                    this.containsSeparatorFuture = true;
                    modelDuaSeparator = new ModelDuaSeparator(ModelDuaSeparator.TYPE_FUTURE);
                }
            }
        }
        if (i != -1) {
            if (i > 0 && !getItem(i - 1).isDua()) {
                if (i - 2 >= 0 && getItem(i - 2).isDua()) {
                    if (((ModelDua) getItem(i - 2)).getDateStatus() == modelDua.getDateStatus()) {
                        i--;
                    }
                } else if (i - 2 < 0 && modelDua.getDate() == 0) {
                    i--;
                }
            }
            if (modelDuaSeparator != null) {
                addItem(Math.max(i - 1, 0), modelDuaSeparator);
                i++;
            }
            addItem(Math.min(i, getItemCount()), modelDua);
        } else {
            if (modelDuaSeparator != null) {
                addItem(modelDuaSeparator);
            }
            addItem(modelDua);
        }
        if (z) {
            this.db_add_dua.saveDua(modelDua);
        }
    }

    public void updateDua(ModelDua modelDua) {
        for (int i = 0; i < getItemCount(); i++) {
            if (getItem(i).isDua()) {
                if (modelDua.getTimeStamp() == ((ModelDua) getItem(i)).getTimeStamp()) {
                    removeItem(i);
                    addDua(modelDua, false);
                }
            }
        }
    }

    public ItemDua getItem(int i) {
        return this.items.get(i);
    }

    public void addItem(ItemDua itemDua) {
        this.items.add(itemDua);
        notifyItemInserted(getItemCount() - 1);
    }

    public void addItem(int i, ItemDua itemDua) {
        this.items.add(i, itemDua);
        notifyItemInserted(i);
    }

    public void removeItem(int i) {
        if (i < 0 || i > getItemCount() - 1) {
            return;
        }
        this.items.remove(i);
        notifyItemRemoved(i);
        int i2 = i - 1;
        if (i2 >= 0 && i <= getItemCount() - 1) {
            if (getItem(i).isDua() || getItem(i2).isDua()) {
                return;
            }
            checkSeparators(((ModelDuaSeparator) getItem(i2)).getType());
            this.items.remove(i2);
            notifyItemRemoved(i2);
            return;
        }
        if (getItemCount() - 1 < 0 || getItem(getItemCount() - 1).isDua()) {
            return;
        }
        checkSeparators(((ModelDuaSeparator) getItem(getItemCount() - 1)).getType());
        int itemCount = getItemCount() - 1;
        this.items.remove(itemCount);
        notifyItemRemoved(itemCount);
    }

    public void checkSeparators(int i) {
        switch (i) {
            case R.string.separator_future /* 2131755436 */:
                this.containsSeparatorFuture = false;
                break;
            case R.string.separator_overdue /* 2131755438 */:
                this.containsSeparatorOverdue = false;
                break;
            case R.string.separator_today /* 2131755439 */:
                this.containsSeparatorToday = false;
                break;
            case R.string.separator_tomorrow /* 2131755440 */:
                this.containsSeparatorTomorrow = false;
                break;
        }
    }

    public void removeAllItems() {
        if (getItemCount() != 0) {
            this.items = new ArrayList();
            notifyDataSetChanged();
            this.containsSeparatorOverdue = false;
            this.containsSeparatorToday = false;
            this.containsSeparatorTomorrow = false;
            this.containsSeparatorFuture = false;
        }
    }

    @Override
    public int getItemCount() {
        return this.items.size();
    }

    public void updateDB(ModelDua modelDua) {
        this.db_add_dua.update().dua(modelDua);
    }

    protected class DuaViewHolder extends RecyclerView.ViewHolder {
        protected TextView date;
        protected ImageView priority;
        protected TextView title;

        public DuaViewHolder(View view, TextView textView, TextView textView2, ImageView imageView) {
            super(view);
            this.title = textView;
            this.date = textView2;
            this.priority = imageView;
        }
    }

    protected class SeparatorViewHolder extends RecyclerView.ViewHolder {
        protected TextView type;

        public SeparatorViewHolder(View view, TextView textView) {
            super(view);
            this.type = textView;
        }
    }


    public void findDuas(String str) {
        removeAllItems();
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.db_add_dua.query().getAllDua("title LIKE ? AND dua_status = ? OR dua_status = ?", new String[]{"%" + str + "%", Integer.toString(1), Integer.toString(0)}, UserDuaDb.DUA_COL_DATE));
        for (int i = 0; i < arrayList.size(); i++) {
            AppLog.d("data", "Title = " + ((ModelDua) arrayList.get(i)).getTitle());
            addDua((ModelDua) arrayList.get(i), false);
        }
    }

    public void addDuasFromDB() {
        AppLog.d(AppLog.MY_LOGS, "addDuasFromDB");
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.db_add_dua.query().getAllDua("dua_status = ? OR dua_status = ?", new String[]{Integer.toString(1), Integer.toString(0)}, UserDuaDb.DUA_COL_DATE));
        for (int i = 0; i < arrayList.size(); i++) {
            AppLog.d(AppLog.MY_LOGS, "addDuasFromDB");
            addDua((ModelDua) arrayList.get(i), false);
        }
    }

    public void moveDua(ModelDua modelDua) {
        AppLog.d(AppLog.MY_LOGS, "A переносить то некуда :)");
        AlarmScheduler.removeAlarmTaskReminder(this.ctx, modelDua.getTimeStamp());
    }
}
