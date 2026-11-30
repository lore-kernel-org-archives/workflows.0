Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058904;
	b=gPgAvwTnWvy1GXTmkSZqGHf4JzGA465LFWstmQspOboWXcigWBlfQLK02iLgrG0i7HvI
	 RxKNdfeeM/KyxkgmlWy2DC+hxgKFLPYqFPmLHPWXvSefwuuYsl3t5puii+fG4vZWDrlIR
	 LQqE/7F/U7LvZvHky8scCsAXoGz7KelFs6iU/AcXVLE8b8S71mVOaYypVWJgiFx8LoNao
	 ni89ZMXR959t173z6qGI3PrphuJR9Q4Lc0LNcMptBdTeycGL+XdYyu0HtJzbExWZ2Nz/o
	 tlTF//bC+ShFVfv3X+1EUPPvmaWjsenK4nYzUJHxpAxiQaPCdAyk5NNRYpM8z/uqCFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058904;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qwHQ8bkH2QqAxe9B0Aa5TIr4g1cW1tb30AKIESwmpwo=;
	b=FDT/qaZRJwyRyuIzApQdC5mfg8Nr+L0zH65AXIAhk/RxTlVsZJ7Gr2VROu1b/N7hBTc9
	 Qk3Wj4tWS1uvCNe1C7/y9j/Nc6HC4w2rvWk30FABHM0IwJLMa6g+r+FKAFRMp9yivMXW6
	 cD3hvbCDt9DP0XTHpA3pqzw6NxIpj87E6P7p8YBmrwdGOwAuOqZtJBkVQ7B3fEpWvEFVv
	 kSk1/nMN5QRKpo4fYhS3RvutAiNV6BW7P9nzuitQyZLbM6AskkxoA9aVpt49lexLaBCU7
	 FtEfQUVIJwAs3w6ej3K8oM6KmQhjwBz1Vy678QXOp9xGB5L2W13SGpj/iK6fevYcc6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TG9bD1RJ;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE115606A32C;
	Mon, 30 Nov 2026 17:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE115606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TG9bD1RJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=qwHQ8bkH2QqAxe9B0Aa5TIr4g1cW1tb30AKIESwmpwo=; b=TG9bD1RJLoOLsv6b0Iymg0UGbH
	k1Q9fina4EwDOLrZ5QJbaGbRaJ5qeMTIoHvzJ6LmvvmB/5FFC5jzL6V/eD4SVMwtg4InSXUna0UXX
	NKwMfHffqLvYZH3V4Ue34w6pcuO/PbtsGljra4/wP3LY66keRkasJA10u3C2Eq+yzHRp3FeQK3DXO
	Hm/DWkLI0PrCC3G62v7jTMFoeRur7VNc4ywP/KT4nc03k4jfc/BkNANXaNJKS2wrIIbW3qQsGvKf/
	z3PmdsYLvCItQ6hEUm5BmmFjE7gsepbVaQ87936Q/Y32VoNQoCMHxD3wF99sPV6M3PthUEoFpOA9s
	LpHHR3hw==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4xx-00000005Myf-0KJw;
	Mon, 30 Nov 2026 17:15:01 +0000
Message-ID: <7511c1e9-a8fe-464a-b041-c98426838d5c@infradead.org>
Date: Mon, 30 Nov 2026 09:15:00 -0800
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs and
 a cover letter
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Leon Romanovsky <leon@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>, Willy Tarreau <w@1wt.eu>,
 Borislav Petkov <bp@alien8.de>, Krzysztof Kozlowski <krzk@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 Mark Brown <broonie@kernel.org>, Geert Uytterhoeven <geert@linux-m68k.org>,
 Marc Zyngier <maz@kernel.org>, Eric Dumazet <edumazet@google.com>,
 Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
 Jonathan Cameron <jic23@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Theodore Ts'o <tytso@mit.edu>, Security Officers <security@kernel.org>,
 workflows@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
References: <20261127143124.1039470-1-sashal@kernel.org>
 <awmU4L01OH9kWEVv@gremlin> <20261127153902.1320179-1-sashal@kernel.org>
 <awmrvCPm6ZI7Yd7_@gremlin> <20261127165951.1741013-1-sashal@kernel.org>
 <aw1q05t0GOw_v9kt@gremlin> <aw2Kb9LzRwYzTn4N@laps>
 <20261130145245.GC31440@unreal> <aw2OIXylx-udNiyl@gremlin>
 <20261130150418.GD31440@unreal> <aw2WsBotfSWlrkvd@gremlin>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <aw2WsBotfSWlrkvd@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/30/26 7:32 AM, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 05:04:18PM +0200, Leon Romanovsky wrote:
>> On Mon, Nov 30, 2026 at 02:55:31PM +0000, Lorenzo Stoakes (ARM) wrote:
>>> On Mon, Nov 30, 2026 at 04:52:45PM +0200, Leon Romanovsky wrote:
>>>> On Mon, Nov 30, 2026 at 09:38:39AM -0500, Sasha Levin wrote:
>>>>> On Mon, Nov 30, 2026 at 12:40:31PM +0000, Lorenzo Stoakes (ARM) wrote:
>>>>>> (Sigh, I guess I got dragged back into this... maybe I'll regret it :)
>>>>
>>>> <...>
>>>>
>>>>>> You're adding more work by doing that, also where we want cover letters for >1
>>>>>> patch, you're now making the _key_ means of getting a gist of the series
>>>>>> actively worse.
>>>>>>
>>>>>> So again, please, don't do that.
>>>>>
>>>>> Cool, if there's a strong objection to the cover letter approach, let's figure
>>>>> out some other way to make it better.
>>>>
>>>> Somehow, we survived the pre-AI era without long cover letters for
>>>> individual patches or even entire series. I wonder why that should
>>>> be different in the AI era.
>>>>
>>>> I think we can all agree on the following:
>>>> 1. Less text is better.
>>>> 2. No to AI prose, but yes to a function ladder.
>>>> 3. Don't hide basic information.

ack this.

>>>> Even these three items will significantly improve our lives. We can tailor
>>>> additional guidelines later.
>>>
>>> It's funny that you are the cited counter-example
>>
>> It is probably my fault, I tried to ride on Sasha's work in this area to
>> solve my issues (item 3). He tried to help me.
> 
> I completely get that need, and I agree if there's a way we could improve this
> I'm all for it.
> 
> But I'd prefer this stuff in the commit message, and separate.
> 
> This patch is conflating a number of things all at once, and I don't think
> succinctness and correctness need to be distinct things.

s/don't/do/ ?

since earlier you said:
I think the correctness bit and the succinctness bit should be separate patches
also.


> As you say this has been the requirement for all of the kernel's recent history.
> 
> --
> Cheers, Lorenzo
> 

-- 
~Randy

