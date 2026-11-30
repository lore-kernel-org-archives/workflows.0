Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058749;
	b=j5YUyI5nv7TcuS0d9cR/9B4AzY7Cy8zeHtR76eJQg7V14a81YeCGeNTe4qUt/9+Iktq6
	 AGsrCm+uI3FOTU42B3FHCuQ8YTsvlqeIIHmuv2dQPCQiwWdCKgt+UGTrMljCpjljw0GcW
	 C/Nj1uLFddtu5Rs4dSS32lE2Wa4xoWNzvCM5FNB4XLzira7Zu/+HYcivxXhoWcjKTR8Ov
	 9kv+CWconuxqlHdxKpGu/cgYd0IbOSNGgm22uOu213kyPf0diesfm0X1C5DLeYR6UA/Aw
	 Zvndg6qRCge1QNvMmBYMURV8doiq90mX+scN4x9SFmxnj9r2uAeFXf2BmpqgRTnkNcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058749;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XOBrOUAmy2gN80UA/Al5+9Q9ZT0vkxwq9/zyIXy1ffA=;
	b=PAznStnXh4R52W5wmfyyvyCSiCTmImXh8O//61O8H8oQPQNyWYBZJii/QrWpBPndgjAN
	 n2+zSpqagjEFu32MwYV9W32J3ORlvvid+V+oMwl8KAHP83VY4SzpU/mg7qpQ1iS3IHFM+
	 Z6UjBCNXD1etefccxYlv+gyyDiuEU/S7Mjt21dobVO/5jEz9RARE6MmF1qt8f6bNimXPd
	 uYktQQMUuiOxzMWqVyza9otkcpILD/BDuypHAyexaWh3lbgRQgzTN5OfS3Cmzc7Np4n38
	 Z4nSfWE3cgEnBjBTMM/ZFoh5vCfKsCaW8y9pAnKBoWmsXQG1RbxXhJgtS4xjIVH7mSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="4q/DLl/p";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94077606A31C;
	Mon, 30 Nov 2026 17:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94077606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4q/DLl/p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=XOBrOUAmy2gN80UA/Al5+9Q9ZT0vkxwq9/zyIXy1ffA=; b=4q/DLl/plWyRIEtQyoo4zdZvW9
	4LBn7tHhi5MmSrFMDTlI2g2K3fjnOXiLV90URv+HRXHjtRYgkwNpFDZF+oh6ad3elka/9lArDI6Kj
	Va80z+UEjLSGdZRYq66hMzJfmU09+5JkGaZCuVGLJiO7+Pnqansk8MRUhWDl73m6uZc1+0dmiLZX5
	Nrsoqn2oAZkmq6SGzFDihfUTqAnydMvk08h2PYXCg5wyRsJ7Zb1bEVxklwTRbrJiYCtwjJsHigkWH
	dS6xJvg92NkvcXyNb/UEEl+XqA62byn4Y/BI/KXqH+3hL0ols3Ur/tdbOptj0i1Za8pCK9/4hescL
	+Wlyuc1g==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4vQ-00000005MhH-2YwS;
	Mon, 30 Nov 2026 17:12:24 +0000
Message-ID: <f580db73-0b6e-46b7-8e84-720a69093e66@infradead.org>
Date: Mon, 30 Nov 2026 09:12:21 -0800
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
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Sasha Levin <sashal@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Willy Tarreau <w@1wt.eu>,
 Borislav Petkov <bp@alien8.de>, Krzysztof Kozlowski <krzk@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 Leon Romanovsky <leon@kernel.org>, Mark Brown <broonie@kernel.org>,
 Geert Uytterhoeven <geert@linux-m68k.org>, Marc Zyngier <maz@kernel.org>,
 Eric Dumazet <edumazet@google.com>, Hans de Goede <hansg@kernel.org>,
 Andrew Lunn <andrew@lunn.ch>, Jonathan Cameron <jic23@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Theodore Ts'o <tytso@mit.edu>, Security Officers <security@kernel.org>,
 workflows@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
References: <33c6cf3a-6b18-4e09-bd5c-68ed2c34de56@kernel.org>
 <awlR9pQUjodcLjZK@gremlin> <20261127133756.455469-1-sashal@kernel.org>
 <awmJ2c87NSDjtSwp@gremlin> <20261127143124.1039470-1-sashal@kernel.org>
 <awmU4L01OH9kWEVv@gremlin> <20261127153902.1320179-1-sashal@kernel.org>
 <awmrvCPm6ZI7Yd7_@gremlin> <20261127165951.1741013-1-sashal@kernel.org>
 <aw1q05t0GOw_v9kt@gremlin> <aw2Kb9LzRwYzTn4N@laps>
 <d26c1cf4-9151-483e-866c-54d4230226eb@kernel.org>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <d26c1cf4-9151-483e-866c-54d4230226eb@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/30/26 9:05 AM, Vlastimil Babka (SUSE) wrote:
> On 11/30/26 15:38, Sasha Levin wrote:
>> Cool, if there's a strong objection to the cover letter approach, let's figure
>> out some other way to make it better.
> 
> I hereby strongly object to the "single patch has a cover letter" approach.

+1

-- 
~Randy

