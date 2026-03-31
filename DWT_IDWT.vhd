LIBRARY ieee;
USE ieee.std_logic_1164.all;
Use ieee.std_logic_unsigned.all;

ENTITY Somador_Nbits IS
Generic (N : positive);
PORT ( 
		a, b			: IN STD_LOGIC_VECTOR (N   DOWNTO 0);
	   s				: OUT STD_LOGIC_VECTOR(N+1 DOWNTO 0));
end Somador_Nbits;

ARCHITECTURE behavior OF Somador_Nbits IS
	signal c: std_logic;  
	signal VI: std_logic_vector(N+1 downto 0);    
   signal axb, abxc : std_logic_vector(N downto 0);
   signal cout : std_logic_vector(N+1 downto 0);		
begin

	c <= '0';                                                                                                   
	 cout(0)<= c;
       approx2: for j in 0 to N generate                                                                                               
	 axb(j) <= a(j) xor b(j);                                                                                                           
	 abxc(j) <= axb(j) xor cout(j); 
		with axb(j) select 
		cout(j+1) <= a(j) when '0',
		  cout(j) when others;
				
	end generate approx2;
	 
	VI(N downto 0)<= abxc;
	VI(N+1)<= cout(N+1);
	s(N+1 downto 0)<=VI(N+1 downto 0);

end architecture;
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
-- Subtrator N-bits com - da ferramenta
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.all;
Use ieee.std_logic_unsigned.all;

ENTITY Subtrator_Nbits IS
Generic (N : positive);
PORT ( 
		a, b			: IN STD_LOGIC_VECTOR (N   DOWNTO 0);
	   s				: OUT STD_LOGIC_VECTOR(N+1 DOWNTO 0));
end Subtrator_Nbits;

ARCHITECTURE behavior OF Subtrator_Nbits IS
--
	signal c: std_logic;  
	signal VI: std_logic_vector(N+1 downto 0);    
   signal axb, abxc, sb: std_logic_vector(N downto 0);
   signal cout : std_logic_vector(N+1 downto 0);	
--
begin

sb <= not b;

	 c <= '1';                                                                                                   
	 cout(0)<= c;
       approx2: for j in 0 to N generate                                                                                               
	 axb(j) <= a(j) xor sb(j);                                                                                                           
	 abxc(j) <= axb(j) xor cout(j); 
		with axb(j) select 
		cout(j+1) <= a(j) when '0',
		  cout(j) when others;
				
	end generate approx2;
	 
	VI(N downto 0)<= abxc;
	VI(N+1)<= cout(N+1);
	s(N+1 downto 0)<=VI(N+1 downto 0);

end architecture;
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
-- Subtrator N-bits com - da ferramenta
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------

LIBRARY ieee;
USE ieee.std_logic_1164.all;
Use ieee.std_logic_unsigned.all;

ENTITY Ferramenta_Somador_Nbits IS
Generic (N : positive);
PORT ( 
		a, b			: IN STD_LOGIC_VECTOR (N   DOWNTO 0);
	   s				: OUT STD_LOGIC_VECTOR(N+1 DOWNTO 0));
end Ferramenta_Somador_Nbits;

ARCHITECTURE behavior OF Ferramenta_Somador_Nbits IS
		
begin

s<= (a(N)& a) + (b(N)& b);
end architecture;
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
-- Subtrator N-bits com - da ferramenta
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.all;
Use ieee.std_logic_unsigned.all;

ENTITY Ferramenta_Subtrator_Nbits IS
Generic (N : positive);
PORT ( 
		a, b			: IN STD_LOGIC_VECTOR (N   DOWNTO 0);
	   s				: OUT STD_LOGIC_VECTOR(N+1 DOWNTO 0));
end Ferramenta_Subtrator_Nbits;

ARCHITECTURE behavior OF Ferramenta_Subtrator_Nbits IS
--

--
begin

s<= (a(N)& a) - (b(N)& b);

end architecture;
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
-- DWT
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.all;
Use ieee.std_logic_unsigned.all;

ENTITY DWT_m2 IS
Generic (N : positive:=7);
PORT ( 
		X1, X2, X3, X4			: IN STD_LOGIC_VECTOR (N   DOWNTO 0);
	   LL, LH, HL, HH			: OUT STD_LOGIC_VECTOR(N   DOWNTO 0));
end DWT_m2;

ARCHITECTURE behavior OF DWT_m2 IS
signal c0, c1, c2, c3 : STD_LOGIC_VECTOR (N+1 DOWNTO 0);
signal d0, d1, d2, d3 : STD_LOGIC_VECTOR (N   DOWNTO 0);
signal s0, s1, s2, s3 : STD_LOGIC_VECTOR (N+1 DOWNTO 0);
--
component Somador_Nbits IS
Generic (N : positive);
PORT ( 
		a, b			: IN STD_LOGIC_VECTOR (N   DOWNTO 0);
	   s				: OUT STD_LOGIC_VECTOR(N+1 DOWNTO 0));
end component; 
--
component Subtrator_Nbits IS
Generic (N : positive);
PORT ( 
		a, b			: IN STD_LOGIC_VECTOR (N   DOWNTO 0);
	   s				: OUT STD_LOGIC_VECTOR(N+1 DOWNTO 0));
end component;
--
begin
--
comp0: Somador_Nbits   generic map(N) port map (X1, X2, c0);
d0 <= c0(N+1 DOWNTO 1);
--
comp1: Subtrator_Nbits generic map(N) port map (X1, X2, c1);
d1 <= c1(N+1 DOWNTO 1);
--
comp2: Somador_Nbits   generic map(N) port map (X3, X4, c2);
d2 <= c2(N+1 DOWNTO 1);
--
comp3: Subtrator_Nbits generic map(N) port map (X3, X4, c3);
d3 <= c3(N+1 DOWNTO 1);
--
--
comp4: Somador_Nbits   generic map(N) port map (d0, d2, s0);
LL <= s0(N+1 DOWNTO 1);
--
comp5: Subtrator_Nbits generic map(N) port map (d0, d2, s1);
LH <= s1(N+1 DOWNTO 1);
--
comp6: Somador_Nbits   generic map(N) port map (d1, d3, s2);
HL <= s2(N+1 DOWNTO 1);
--
comp7: Subtrator_Nbits generic map(N) port map (d1, d3, s3);
HH <= s3(N+1 DOWNTO 1);
--
end architecture;
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
-- IDWT
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.all;
Use ieee.std_logic_unsigned.all;

ENTITY IDWT_m2 IS
Generic (N : positive:=7);
PORT ( 
		LL, LH, HL, HH			: IN STD_LOGIC_VECTOR (N   DOWNTO 0);
	   X1, X2, X3, X4			: OUT STD_LOGIC_VECTOR(N   DOWNTO 0));
end IDWT_m2;

ARCHITECTURE behavior OF IDWT_m2 IS
signal c0, c1, c2, c3 : STD_LOGIC_VECTOR (N+1 DOWNTO 0);
signal d0, d1, d2, d3 : STD_LOGIC_VECTOR (N   DOWNTO 0);
signal s0, s1, s2, s3 : STD_LOGIC_VECTOR (N+1 DOWNTO 0);
--
component Ferramenta_Somador_Nbits IS
Generic (N : positive);
PORT ( 
		a, b			: IN STD_LOGIC_VECTOR (N   DOWNTO 0);
	   s				: OUT STD_LOGIC_VECTOR(N+1 DOWNTO 0));
end component; 
--
component Ferramenta_Subtrator_Nbits IS
Generic (N : positive);
PORT ( 
		a, b			: IN STD_LOGIC_VECTOR (N   DOWNTO 0);
	   s				: OUT STD_LOGIC_VECTOR(N+1 DOWNTO 0));
end component;
--
begin
--
comp0: Somador_Nbits  				generic map(N) port map (LL, LH, c0);
d0 <= c0(N DOWNTO 0);
--
comp1: Ferramenta_Subtrator_Nbits 	generic map(N) port map (LL, LH, c1);
d1 <= c1(N DOWNTO 0);
--
comp2: Somador_Nbits   				generic map(N) port map (HL, HH, c2);
d2 <= c2(N DOWNTO 0);
--
comp3: Ferramenta_Subtrator_Nbits 	generic map(N) port map (HL, HH, c3);
d3 <= c3(N DOWNTO 0);
--
--
comp4: Somador_Nbits   				generic map(N) port map (d0, d2, s0);
X1 <= s0(N DOWNTO 0);
--
comp5: Ferramenta_Subtrator_Nbits 	generic map(N) port map (d0, d2, s1);
X2 <= s1(N DOWNTO 0);
--
comp6: Somador_Nbits   				generic map(N) port map (d1, d3, s2);
X3 <= s2(N DOWNTO 0);
--
comp7: Ferramenta_Subtrator_Nbits 	generic map(N) port map (d1, d3, s3);
X4 <= s3(N DOWNTO 0);
--
end architecture;
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
-- IDWT
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.all;
Use ieee.std_logic_unsigned.all;

ENTITY DWT_IDWT IS
Generic (N : positive:=7);
PORT ( 
		 X1,  X2,  X3,  X4   : IN  STD_LOGIC_VECTOR(N   DOWNTO 0);
	    LL,  LH,  HL,  HH,
		iLL, iLH, iHL, iHH	: OUT STD_LOGIC_VECTOR(N   DOWNTO 0)
		);
end DWT_IDWT;

ARCHITECTURE behavior OF DWT_IDWT IS
--
component DWT_m2 IS
Generic (N : positive:=7);
PORT ( 
		X1, X2, X3, X4			: IN  STD_LOGIC_VECTOR(N   DOWNTO 0);
	   LL, LH, HL, HH			: OUT STD_LOGIC_VECTOR(N   DOWNTO 0));
end component; 
--
component IDWT_m2 IS
Generic (N : positive:=7);
PORT ( 
		LL, LH, HL, HH			: IN  STD_LOGIC_VECTOR(N   DOWNTO 0);
	   X1, X2, X3, X4			: OUT STD_LOGIC_VECTOR(N   DOWNTO 0));
end component;
--
signal wLL, wLH, wHL, wHH 	: STD_LOGIC_VECTOR(N   DOWNTO 0);
--
begin
--
comp0: DWT_m2  port map (X1,  X2  , X3 , X4 , wLL, wLH, wHL, wHH);

comp1: IDWT_m2 port map (wLL, wLH, wHL, wHH, iLL, iLH, iHL, iHH);
LL <= wLL;
LH <= wLH;
HL <= wHL;
HH <= wHH;
--
end architecture;