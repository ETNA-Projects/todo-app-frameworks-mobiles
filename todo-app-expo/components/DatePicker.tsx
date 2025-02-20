import React from "react";
import { Platform, } from "react-native";
import DateTimePicker from "@react-native-community/datetimepicker";

interface DatePickerProps {
  value: Date;
  isVisible: boolean;
  onChange: (date: Date) => void;
  onClose: () => void;
}

const DatePicker: React.FC<DatePickerProps> = ({ value, isVisible, onChange, onClose }) => {
  const handleDateChange = (_: any, selectedDate?: Date) => {
    onClose(); // Fermer le picker dans tous les cas
    if (selectedDate) {
      onChange(selectedDate);
    }
  };

  if (!isVisible) return null;

  return (
    <DateTimePicker
      value={value}
      mode="date"
      display={Platform.OS === "ios" ? "spinner" : "default"}
      onChange={handleDateChange}
      themeVariant="light"
      minimumDate={new Date()}
      textColor="#2F80ED"
    />
  );
};

export default DatePicker;