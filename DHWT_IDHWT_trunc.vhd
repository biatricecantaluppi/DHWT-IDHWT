LIBRARY ieee;
USE ieee.std_logic_1164.all;
Use ieee.std_logic_unsigned.all;

ENTITY Somador_Nbits IS
Generic (N : positive; K : positive);
PORT ( 
		a, b			: IN STD_LOGIC_VECTOR (N   DOWNTO 0);
	    s				: OUT STD_LOGIC_VECTOR(N+1 DOWNTO 0));
end Somador_Nbits;

ARCHITECTURE behavior OF Somador_Nbits IS
	signal c     : std_logic;
    signal VI    : std_logic_vector(N+1 downto 0);
    signal axb, abxc : std_logic_vector(N downto K);
    signal cout  : std_logic_vector(N+1 downto K);
begin

    approx : for j in 0 to K-1 generate
        VI(j) <= '0';
    end generate approx;

    c <= '0';
    cout(K) <= c;

    approx2 : for j in K to N generate
        axb(j)   <= a(j) xor b(j);
        abxc(j)  <= axb(j) xor cout(j);

        with axb(j) select 
            cout(j+1) <= a(j) when '0',
            cout(j) when others;
    end generate approx2;

    VI(N downto K) <= abxc;
    VI(N+1)        <= cout(N+1);
    s(N+1 downto 0) <= VI(N+1 downto 0);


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
Generic (N : positive; K : positive);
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
Generic (N : positive; K : positive);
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
comp0: Somador_Nbits   generic map(N,K) port map (X1, X2, c0);
d0 <= c0(N+1 DOWNTO 1);
--
comp1: Subtrator_Nbits generic map(N) port map (X1, X2, c1);
d1 <= c1(N+1 DOWNTO 1);
--
comp2: Somador_Nbits   generic map(N,K) port map (X3, X4, c2);
d2 <= c2(N+1 DOWNTO 1);
--
comp3: Subtrator_Nbits generic map(N) port map (X3, X4, c3);
d3 <= c3(N+1 DOWNTO 1);
--
--
comp4: Somador_Nbits   generic map(N,K) port map (d0, d2, s0);
LL <= s0(N+1 DOWNTO 1);
--
comp5: Subtrator_Nbits generic map(N) port map (d0, d2, s1);
LH <= s1(N+1 DOWNTO 1);
--
comp6: Somador_Nbits   generic map(N,K) port map (d1, d3, s2);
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
Generic (N : positive; K : positive);
PORT ( 
		LL, LH, HL, HH			: IN STD_LOGIC_VECTOR (N   DOWNTO 0);
	    X1, X2, X3, X4			: OUT STD_LOGIC_VECTOR(N   DOWNTO 0));
end IDWT_m2;

ARCHITECTURE behavior OF IDWT_m2 IS
signal c0, c1, c2, c3 : STD_LOGIC_VECTOR (N+1 DOWNTO 0);
signal d0, d1, d2, d3 : STD_LOGIC_VECTOR (N   DOWNTO 0);
signal s0, s1, s2, s3 : STD_LOGIC_VECTOR (N+1 DOWNTO 0);
--
component Somador_Nbits IS
Generic (N : positive; K : positive);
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
comp0: Somador_Nbits   generic map(N,K) port map (LL, LH, c0);
d0 <= c0(N DOWNTO 0);
--
comp1: Ferramenta_Subtrator_Nbits generic map(N) port map (LL, LH, c1);
d1 <= c1(N DOWNTO 0);
--
comp2: Somador_Nbits   generic map(N,K) port map (HL, HH, c2);
d2 <= c2(N DOWNTO 0);
--
comp3: Ferramenta_Subtrator_Nbits generic map(N) port map (HL, HH, c3);
d3 <= c3(N DOWNTO 0);
--
--
comp4: Somador_Nbits   generic map(N,K) port map (d0, d2, s0);
X1 <= s0(N DOWNTO 0);
--
comp5: Ferramenta_Subtrator_Nbits generic map(N) port map (d0, d2, s1);
X2 <= s1(N DOWNTO 0);
--
comp6: Somador_Nbits   generic map(N,K) port map (d1, d3, s2);
X3 <= s2(N DOWNTO 0);
--
comp7: Ferramenta_Subtrator_Nbits generic map(N) port map (d1, d3, s3);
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

ENTITY DHWT_IDHWT_trunc IS
Generic (N : positive:=8);
PORT ( clk: IN  STD_LOGIC;
		X1,  X2,  X3,  X4   	: IN  STD_LOGIC_VECTOR(N   DOWNTO 0);
	    LL1,  
		iLL1, iLH1, iHL1, iHH1,
		
		LL2,  
		iLL2, iLH2, iHL2, iHH2,
		
		LL3,  
		iLL3, iLH3, iHL3, iHH3,
		
		LL4,  
		iLL4, iLH4, iHL4, iHH4,
		
		LL5,  
		iLL5, iLH5, iHL5, iHH5,
		
		LL6,  
		iLL6, iLH6, iHL6, iHH6,
		
		LL7,  
		iLL7, iLH7, iHL7, iHH7,
		
		LL8,  
		iLL8, iLH8, iHL8, iHH8 : OUT STD_LOGIC_VECTOR(N   DOWNTO 0)
		);
end ENTITY;

ARCHITECTURE behavior OF DHWT_IDHWT_trunc IS
--
component DWT_m2 IS
Generic (N : positive; K : positive);
PORT ( 
		X1, X2, X3, X4			: IN  STD_LOGIC_VECTOR(N   DOWNTO 0);
	    LL, LH, HL, HH			: OUT STD_LOGIC_VECTOR(N   DOWNTO 0));
end component; 
--
component IDWT_m2 IS
Generic (N : positive; K : positive);
PORT ( 
		LL, LH, HL, HH			: IN  STD_LOGIC_VECTOR(N   DOWNTO 0);
	    X1, X2, X3, X4			: OUT STD_LOGIC_VECTOR(N   DOWNTO 0));
end component;
--
signal wLL1, wLH1, wHL1, wHH1 	: STD_LOGIC_VECTOR(N   DOWNTO 0);
signal wLL2, wLH2, wHL2, wHH2 	: STD_LOGIC_VECTOR(N   DOWNTO 0);
signal wLL3, wLH3, wHL3, wHH3 	: STD_LOGIC_VECTOR(N   DOWNTO 0);
signal wLL4, wLH4, wHL4, wHH4 	: STD_LOGIC_VECTOR(N   DOWNTO 0);
signal wLL5, wLH5, wHL5, wHH5 	: STD_LOGIC_VECTOR(N   DOWNTO 0);
signal wLL6, wLH6, wHL6, wHH6 	: STD_LOGIC_VECTOR(N   DOWNTO 0);
signal wLL7, wLH7, wHL7, wHH7 	: STD_LOGIC_VECTOR(N   DOWNTO 0);
signal wLL8, wLH8, wHL8, wHH8 	: STD_LOGIC_VECTOR(N   DOWNTO 0);
--
begin
--
DHWT_k1	: DWT_m2  generic map(N,1) port map (X1,  X2  , X3 , X4 , wLL1, wLH1, wHL1, wHH1);

iDHWT_k1 : IDWT_m2 generic map(N,1) port map (wLL1, wLH1, wHL1, wHH1, iLL1, iLH1, iHL1, iHH1);

LL1 <= wLL1;

DHWT_k2 : DWT_m2 generic map (N, 2)  port map (X1,  X2  , X3 , X4 ,  wLL2, wLH2, wHL2, wHH2);

iDHWT_k2 : IDWT_m2 generic map (N, 2)  port map (wLL2, wLH2, wHL2, wHH2, iLL2, iLH2, iHL2, iHH2);

LL2 <= wLL2;

DHWT_k3 : DWT_m2 generic map (N, 3)
port map (X1,  X2  , X3 , X4 , wLL3, wLH3, wHL3, wHH3);

iDHWT_k3 : IDWT_m2 generic map (N, 3)
port map (wLL3, wLH3, wHL3, wHH3, iLL3, iLH3, iHL3, iHH3);

LL3 <= wLL3;

DHWT_k4 : DWT_m2 generic map (N, 4)
port map (X1,  X2  , X3 , X4 , wLL4, wLH4, wHL4, wHH4);

iDHWT_k4 : IDWT_m2 generic map (N, 4)
port map (wLL4, wLH4, wHL4, wHH4, iLL4, iLH4, iHL4, iHH4);

LL4 <= wLL4;

DHWT_k5 : DWT_m2 generic map (N, 5)
port map (X1,  X2  , X3 , X4 , wLL5, wLH5, wHL5, wHH5);

iDHWT_k5 : IDWT_m2 generic map (N, 5)
port map (wLL5, wLH5, wHL5, wHH5, iLL5, iLH5, iHL5, iHH5);

LL5 <= wLL5;

DHWT_k6 : DWT_m2 generic map (N, 6)
port map (X1,  X2  , X3 , X4 , wLL6, wLH6, wHL6, wHH6);

iDHWT_k6 : IDWT_m2 generic map (N, 6)
port map (wLL6, wLH6, wHL6, wHH6, iLL6, iLH6, iHL6, iHH6);

LL6 <= wLL6;

DHWT_k7 : DWT_m2 generic map (N, 7)
port map (X1,  X2  , X3 , X4 , wLL7, wLH7, wHL7, wHH7);

iDHWT_k7 : IDWT_m2 generic map (N, 7)
port map (wLL7, wLH7, wHL7, wHH7, iLL7, iLH7, iHL7, iHH7);

LL7 <= wLL7;

DHWT_k8 : DWT_m2 generic map (N, 8)
port map (X1,  X2  , X3 , X4 , wLL8, wLH8, wHL8, wHH8);

iDHWT_k8 : IDWT_m2 generic map (N, 8)
port map (wLL8, wLH8, wHL8, wHH8, iLL8, iLH8, iHL8, iHH8);

LL8 <= wLL8;

--
end architecture;