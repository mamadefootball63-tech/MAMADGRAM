import { Stack } from 'expo-router';
import { StatusBar } from 'expo-status-bar';
import { I18nManager } from 'react-native';
I18nManager.allowRTL(true); I18nManager.forceRTL(true);
export default function RootLayout(){return <><StatusBar style="dark"/><Stack screenOptions={{headerShown:false,contentStyle:{backgroundColor:'#F3F7FB'}}}/></>}
