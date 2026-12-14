import { SafeAreaView, Text, TextInput, TouchableOpacity, View, StyleSheet } from 'react-native';

export default function App() {
  return (
    <SafeAreaView style={styles.shell}>
      <View style={styles.topbar}><Text style={styles.title}>Mr Youssef AI</Text><Text style={styles.menu}>☰</Text></View>
      <View style={styles.chat}><Text style={styles.message}>أهلاً. أنا Egypt AI. المنصة جاهزة للمرحلة التالية.</Text></View>
      <View style={styles.composer}>
        <TextInput style={styles.input} placeholder="اكتب أمرك..." placeholderTextColor="#8fa0c0" />
        <TouchableOpacity style={styles.button}><Text style={styles.buttonText}>➤</Text></TouchableOpacity>
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  shell:{flex:1,backgroundColor:'#0b1020'},topbar:{flexDirection:'row-reverse',justifyContent:'space-between',padding:16,borderBottomWidth:1,borderBottomColor:'#24304f'},
  title:{color:'#fff',fontWeight:'bold'},menu:{color:'#fff',fontSize:20},chat:{flex:1,padding:16},
  message:{color:'#eef2ff',backgroundColor:'#151d33',padding:14,borderRadius:14,lineHeight:24},
  composer:{flexDirection:'row-reverse',gap:8,padding:12,borderTopWidth:1,borderTopColor:'#24304f'},
  input:{flex:1,backgroundColor:'#11182b',color:'#fff',borderRadius:12,padding:12,borderWidth:1,borderColor:'#2d3a5c'},
  button:{width:48,height:48,borderRadius:12,backgroundColor:'#151d33',alignItems:'center',justifyContent:'center'},buttonText:{color:'#fff',fontSize:18}
});
